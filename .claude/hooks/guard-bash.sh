#!/usr/bin/env bash
# PreToolUse hook dla narzędzia Bash — zabezpieczenie zasad z AGENTS.md.
#
# BLOKUJE (kod wyjścia 2 — komenda się nie wykona):
#   - jakąkolwiek zmianę w projects/<projekt>/code/ (repo klienta): zapis plików (cp, sed -i, >, python, npm…)
#     oraz komendy git zmieniające stan (commit, push, merge, checkout, pull, stash…) i `gh`;
#   - użycie plików z sekretami (.env, .env.local…, *.pem, *.key) w terminalu.
#
# PYTA O ZGODĘ (okno w aplikacji — kliknąć musi użytkownik, asystent nie może sam zatwierdzić):
#   - commit, push, merge, rebase, worktree itp. w pozostałych repozytoriach (open-pm, prototypy)
#     i każde `gh`. Asystent uruchamia je tylko na wyraźną prośbę użytkownika; okno chroni przed przypadkiem.
#
# Reguły w .claude/settings.json porównują początek komendy, więc da się je obejść
# (np. `git -c x=y push`, `env git push`, `sh -c "git push"`, `cd code/app && git checkout .`).
# Ten skrypt sprawdza całą komendę i katalog roboczy. Nie wymaga jq ani pythona.
# Ograniczenia: nie widzi procesów uruchamianych przez skrypty (npm, make…) ani ścieżek
# zbudowanych dynamicznie w czasie wykonania. W trybach z automatycznym zatwierdzaniem
# (np. bypass permissions) okno zgody może się nie pojawić — blokady (exit 2) działają zawsze.

input="$(cat)"

extract() { # $1 = klucz JSON o wartości tekstowej
  printf '%s' "$input" | sed -nE "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"(([^\"\\\\]|\\\\.)*)\".*/\1/p" | head -n 1
}

cmd="$(extract command)"
cwd="$(extract cwd)"
[ -z "$cmd" ] && cmd="$input"

# Treść heredoca z cytowanym ogranicznikiem (<<'EOF', <<"EOF", <<\EOF) podanego do `cat` / `tee`
# (także `$(cat <<'EOF' … EOF)`) to zwykły tekst: bash go nie wykonuje ani nie rozwija.
# Zastępujemy ją znakiem Q, żeby ścieżka albo słowo z treści zapisywanego pliku nie blokowały komendy.
# Linia z << zostaje (cel przekierowania nadal jest sprawdzany). Treść zostaje, gdy ogranicznik
# jest bez cudzysłowu (działa $(…)), gdy w linii jest potok (`cat <<'EOF' | sh`) albo inny
# odbiorca niż cat / tee (np. `bash <<'EOF'`).
strip_heredocs() {
  printf '%s' "$1" | awk -v q="'" '
    {
      n = split($0, L, /\\n/)
      out = ""; delim = ""; dash = 0
      re = "<<-?[ ]*(" q "[A-Za-z_][A-Za-z0-9_]*" q "|\\\\\"[A-Za-z_][A-Za-z0-9_]*\\\\\"|\\\\[A-Za-z_][A-Za-z0-9_]*)"
      for (i = 1; i <= n; i++) {
        line = L[i]
        if (delim != "") {
          t = line
          if (dash) sub(/^(\\t)+/, "", t)
          if (t == delim) { delim = ""; out = out (i > 1 ? "\\n" : "") line }
          else out = out (i > 1 ? "\\n" : "") "Q"
          continue
        }
        out = out (i > 1 ? "\\n" : "") line
        if (match(line, re)) {
          pre = substr(line, 1, RSTART - 1); tok = substr(line, RSTART, RLENGTH)
          post = substr(line, RSTART + RLENGTH)
          k = split(pre, P, /[;&|]/); seg = P[k]
          if ((seg ~ /^[ (]*(cat|tee)([ ]|$)/ || seg ~ /\$\([ ]*cat[ ]*$/) && post !~ /[|]/ && post !~ /<</) {
            dash = (tok ~ /^<<-/)
            d = tok; sub(/^<<-?[ ]*/, "", d); gsub(q, "", d); gsub(/\\/, "", d); gsub(/"/, "", d)
            delim = d
          }
        }
      }
      printf "%s", out
    }'
}
cmd="$(strip_heredocs "$cmd")"
# Sekwencje \n i \t z JSON-a traktuj jak separatory komend.
cmd="$(printf '%s' "$cmd" | sed -E 's/\\n/ ; /g; s/\\t/ /g')"

block() {
  echo "Zablokowane przez .claude/hooks/guard-bash.sh: $1" >&2
  echo "Zasady: AGENTS.md → „Bezpieczeństwo”. Jeśli to konieczne, użytkownik uruchamia tę komendę sam, w swoim terminalu." >&2
  exit 2
}

ask() {
  # Odpowiedź JSON dla Claude Code: wymuś okno zgody użytkownika.
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"%s"}}\n' "$1"
  exit 0
}

has() { printf '%s' "$cmd" | grep -Eq -- "$1"; }
cwd_has() { printf '%s' "$cwd" | grep -Eq -- "$1"; }

# Wersja komendy bez treści w cudzysłowach — żeby `grep "git push" README.md` albo
# `grep -rn "npm install" code/app` nie były traktowane jak wykonanie tych komend.
# Gdy komenda wykonuje tekst z cudzysłowów (sh -c, bash -c, eval), sprawdzamy całość.
unq="$(printf '%s' "$cmd" | sed -E 's/\\"([^"\\]|\\[^"])*\\"/Q/g; s/'"'"'[^'"'"']*'"'"'/Q/g')"
if has '(^|[^[:alnum:]_-])(sh|bash|zsh|dash|ksh)[[:space:]]+-[a-zA-Z]*c' || has '(^|[^[:alnum:]_-])eval([[:space:]]|$)'; then
  unq="$cmd"
fi
run() { printf '%s' "$unq" | grep -Eq -- "$1"; }

# Wywołanie gita z dowolnymi opcjami globalnymi przed podkomendą: git, /usr/bin/git, env git,
# git -C <ścieżka>, git -c k=v, git --git-dir=… itd.
GIT='(^|[^[:alnum:]_.-])git([[:space:]]+-[^[:space:]]+([[:space:]]+[^-[:space:]][^[:space:]]*)?)*[[:space:]]+'
END='([[:space:]]|$|[;&|)"'"'"'\\])'
# Koniec segmentu ścieżki: ukośnik, spacja, separator komendy, cudzysłów albo koniec.
SEG='([/[:space:];&|)"'"'"'\\]|$)'
# Komendy git zmieniające historię lub wysyłające kod.
HISTORY="${GIT}(push|commit|commit-tree|update-ref|merge|rebase|am|cherry-pick|revert|worktree|filter-branch|filter-repo|replace|subtree|send-pack|svn|p4)${END}"
GH='(^|[^[:alnum:]_.-])gh([[:space:]]|$)'

# --- Czy komenda dotyczy projects/<p>/code/ (repo klienta)? ---
in_code=0
# a) ścieżka projects/<p>/code — z ukośnikiem lub bez (np. `cd projects/p/code && …`, `D=projects/p/code;`)
has "projects/[^/[:space:]\"']+/code${SEG}" && in_code=1
# b) katalog roboczy wewnątrz code/
cwd_has '/projects/[^/]+/code(/|$)' && in_code=1
# c) względne `code/` — zależnie od miejsca, z którego startuje komenda
BARE="(^|[[:space:]\"'=])code${SEG}"
UP="(^|[[:space:]\"'=])(\.\./)+code${SEG}"
if cwd_has '/projects/[^/]+/prototypes(/|$)'; then
  # w prototypie folder `code/` może należeć do repo klienta — liczy się tylko wyjście w górę (../../code)
  has "$UP" && in_code=1
elif cwd_has '/projects/[^/]+(/|$)'; then
  { has "$BARE" || has "$UP"; } && in_code=1
elif has 'projects/'; then
  # np. `cd projects/p && cd code/app && …`
  { has "$BARE" || has "$UP"; } && in_code=1
fi

# --- 1. Sekrety — zawsze zablokowane (.env bez wzorców .env.example / .sample / .template, *.pem, *.key). ---
if has '(^|[^[:alnum:]_.-])\.env(\.(local|production|prod|development|dev|staging|test)|\.[[:alnum:]_-]+\.local)?([^[:alnum:]_.-]|$)' \
  || has '[[:alnum:]_-]\.(pem|key)([^[:alnum:]_]|$)'; then
  block "komenda dotyczy pliku z sekretami (.env, *.pem, *.key). Nazwy zmiennych bierz z .env.example; wartości testowe zapisuj narzędziem Write."
fi

# --- 2. Repo klienta w projects/<p>/code/ — zawsze tylko do odczytu. ---
if [ "$in_code" -eq 1 ]; then
  if run "$HISTORY" || run "$GH"; then
    block "repo klienta w projects/*/code/ — asystent nigdy w nim nie commituje, nie pushuje, nie merguje i nie używa gh (AGENTS.md)."
  fi
  W='(^|[;&|(`[:space:]"'"'"'/])'
  if run "${W}(cp|mv|rm|rmdir|touch|mkdir|ln|chmod|chown|tee|truncate|install|rsync|unzip|tar|patch|dd|curl|wget|npm|npx|yarn|pnpm|bun|pip|pip3|make|python|python3|node|deno|ruby|perl|php|awk|gawk|osascript)([[:space:]]|$)" \
    || run '(^|[^[:alnum:]_-])sed[[:space:]]+(-[a-zA-Z]*i|--in-place)'; then
    block "projects/*/code/ jest tylko do odczytu (czytaj przez Read / cat / grep, pisz narzędziem Write poza code/)."
  fi
  # Przekierowania do pliku (poza /dev/null i duplikacją deskryptorów).
  redir="$(printf '%s' "$unq" | sed -E 's#[0-9]*>>?[[:space:]]*/dev/null##g; s#[0-9]*>&[0-9-]##g; s#&>[[:space:]]*/dev/null##g')"
  if printf '%s' "$redir" | grep -Eq '>'; then
    block "przekierowanie do pliku w komendzie dotyczącej projects/*/code/ — code/ jest tylko do odczytu."
  fi
  if run "${GIT}(checkout|switch|restore|stash|clean|pull|fetch|reset|apply|tag|init|mv|rm|add|gc|prune|submodule|lfs|notes)${END}" \
    || run "${GIT}branch[[:space:]]+(-[dDmMcCf]|--(delete|move|copy|force|set-upstream-to|unset-upstream)|[^-[:space:]])" \
    || run "${GIT}remote[[:space:]]+(add|set-url|remove|rm|rename|prune|set-head|set-branches)" \
    || run "${GIT}config[[:space:]]+(--(global|local|system|worktree)[[:space:]]+)?(--(add|unset|unset-all|replace-all|rename-section|remove-section)|[^-[:space:]]+[[:space:]]+[^-[:space:]])"; then
    block "komenda git zmienia stan repozytorium w projects/*/code/ — odświeżenie kodu (fetch / pull / checkout) robi użytkownik."
  fi
fi

# --- 3. Commit / push / merge i gh poza code/ — tylko za zgodą użytkownika w oknie aplikacji. ---
if run "$HISTORY"; then
  ask "Commit / push / merge / rebase zmienia historię repozytorium. Zatwierdź tylko, jeśli sam o to poprosiłeś (repo open-pm lub prototyp, nigdy code/)."
fi
if run "$GH"; then
  ask "Komenda gh łączy się z GitHubem. Zatwierdź tylko, jeśli sam o to poprosiłeś."
fi

exit 0
