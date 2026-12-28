#!/usr/bin/env bash
# Prüft vor dem Veröffentlichen, ob alles zusammenpasst. Liest nur, ändert nichts.
# Aufruf im Projektordner:  bash pruefen.sh X.Y.Z
# Ende mit 1, wenn es mindestens einen FEHLER gibt.

v="$1"
if ! [[ "$v" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then echo "Aufruf: bash pruefen.sh X.Y.Z"; exit 2; fi
cd "$(git rev-parse --show-toplevel 2>/dev/null)" 2>/dev/null || { echo "FEHLER  kein Git-Projekt"; exit 2; }

bad=0
ok()     { echo "ok      $*"; }
fehler() { echo "FEHLER  $*"; bad=1; }
ansehen(){ echo "ANSEHEN $*"; }
re="${v//./\\.}"

# Versionsnummer
if [ -f js/app.js ] && grep -q "APP_VERSION *=" js/app.js; then
  grep -qE "APP_VERSION *= *['\"]$re['\"]" js/app.js && ok "APP_VERSION" || fehler "APP_VERSION in js/app.js ist nicht $v"
fi
if [ -f sw.js ]; then
  grep -qE "CACHE *= *['\"][^'\"]*v$re['\"]" sw.js && ok "CACHE in sw.js" || fehler "CACHE in sw.js ist nicht $v"
fi

# Änderungsliste: neueste Version steht oben, mit Datum
top="$(grep -m1 '^## ' CHANGELOG.md 2>/dev/null | tr -d '\r')"
if [[ "$top" =~ ^\#\#\ $re\ –\ [0-9]{2}\.[0-9]{2}\.[0-9]{4}$ ]]; then
  ok "CHANGELOG: $top"
  [[ "$top" == *"$(date +%d.%m.%Y)" ]] || ansehen "Datum im CHANGELOG ist nicht heute"
else fehler "CHANGELOG.md beginnt nicht mit '## $v – TT.MM.JJJJ', sondern: ${top:-nichts}"; fi

# Tag darf es noch nicht geben (auch auf GitHub nicht)
if git rev-parse -q --verify "refs/tags/v$v" >/dev/null; then fehler "Tag v$v gibt es hier schon"; fi
if remote="$(git ls-remote --tags origin "v$v" 2>/dev/null)"; then
  [ -z "$remote" ] && ok "Tag v$v ist frei" || fehler "Tag v$v gibt es auf GitHub schon"
else ansehen "GitHub nicht erreichbar, Tag dort nicht geprüft"; fi

# Absender: nur die noreply-Adresse
[[ "$(git config user.email)" == *@users.noreply.github.com ]] && ok "Absender ist die noreply-Adresse" || fehler "Git-Absender ist keine GitHub-noreply-Adresse"

# Private Notizen bleiben draußen
git check-ignore -q CLAUDE.local.md && ok "CLAUDE.local.md wird ignoriert" || fehler "CLAUDE.local.md steht nicht in .gitignore"
priv="$(git ls-files | grep -E '\.local\.')"
[ -z "$priv" ] || fehler "private Datei im Repo: $priv"

# Alles, was seit origin/main neu ist: Commits, offene Änderungen und neue Dateien
base="$(git merge-base HEAD origin/main 2>/dev/null || echo HEAD)"
behind="$(git rev-list --count HEAD..origin/main 2>/dev/null || echo 0)"
[ "$behind" = 0 ] || ansehen "origin/main ist $behind Commit(s) weiter als dieser Stand"

neu="$(git ls-files --others --exclude-standard)"
[ -z "$neu" ] || ansehen "neue Dateien: $(echo "$neu" | tr '\n' ' ')"

added() {
  git -c core.quotepath=off -c core.safecrlf=false diff --no-ext-diff --no-color -U0 "$base" | awk '/^\+\+\+ /{f=substr($0,7);next} /^\+/{print f": "substr($0,2)}'
  git -c core.quotepath=off ls-files --others --exclude-standard -z | while IFS= read -r -d '' f; do grep -IH '' "$f" | sed 's/:/: /'; done
}
muster='[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,}|[A-Za-z]:[\\/]+Users[\\/]|/(home|Users|c/Users)/[a-z]|iCloud[D]rive|gh[pousr]_[A-Za-z0-9]{20}|github_pa[t]_|sk-[A-Za-z0-9-]{20}|BEGIN [A-Z ]*PRIVATE KEY'
funde="$(added | grep -aE "$muster" | grep -avE '(noreply@anthropic\.com|git@github\.com)' | cut -c1-200)"
if [ -z "$funde" ]; then ok "keine Mail-Adressen, lokalen Pfade oder Schlüssel in den Änderungen"
else fehler "möglicherweise privat:"; echo "$funde" | head -20 | sed 's/^/        /'; fi

# Dateien, die die App lädt, aber der Service Worker nicht kennt
if [ -f sw.js ]; then
  for f in $( { git -c core.safecrlf=false diff --name-only --diff-filter=A "$base"; echo "$neu"; } | grep -E '^(js|css|lib)/' | sort -u); do
    grep -qF "$f" sw.js || ansehen "$f steht nicht in der Dateiliste von sw.js"
  done
fi

echo
[ "$bad" = 0 ] && echo "Bereit. Noch selbst prüfen: Personennamen und andere private Angaben im Diff." || echo "Noch nicht bereit."
exit $bad
