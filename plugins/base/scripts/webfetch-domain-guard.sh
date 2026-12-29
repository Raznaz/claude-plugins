#!/usr/bin/env bash
# PreToolUse (WebFetch): listed domains are allowed, others need the user's confirmation.
# Listed domain: permissionDecision "allow" (deny and ask rules still apply).
# Anything else: permissionDecision "ask". If the check cannot run: exit 2 (block).

# A domain also covers its subdomains.
ALLOWED_DOMAINS=(
  nextjs.org
  react.dev
  nestjs.com
  prisma.io
  typescriptlang.org
  nodejs.org
  developer.mozilla.org
  tailwindcss.com
  vitest.dev
  jestjs.io
  testing-library.com
  postgresql.org
  docs.npmjs.com
  code.claude.com
  docs.claude.com
  docs.github.com
  w3.org
)

decide() { # $1 - allow|ask, $2 - reason
  jq -n --arg decision "$1" --arg reason "webfetch-domain-guard: $2" '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: $decision,
      permissionDecisionReason: $reason
    }
  }' || { echo "webfetch-domain-guard: не удалось сформировать решение" >&2; exit 2; }
  exit 0
}

command -v jq >/dev/null 2>&1 || { echo "webfetch-domain-guard: jq не найден (brew install jq)" >&2; exit 2; }
url=$(jq -er '.tool_input.url') || { echo "webfetch-domain-guard: во входных данных нет URL" >&2; exit 2; }

# Only a plain http(s)://host[:port] form is trusted; userinfo, backslashes and
# non-ASCII hosts fail the match, so they cannot disguise the real host.
pattern='^[Hh][Tt][Tt][Pp][Ss]?://([A-Za-z0-9.-]+)(:[0-9]+)?([/?#]|$)'
[[ $url =~ $pattern ]] || decide ask "нестандартный URL, проверьте его перед запросом"

host=$(tr '[:upper:]' '[:lower:]' <<<"${BASH_REMATCH[1]}")
host=${host%.}

for domain in "${ALLOWED_DOMAINS[@]}"; do
  [[ $host == "$domain" || $host == *".$domain" ]] && decide allow "домен $host в списке разрешённых"
done

decide ask "домен $host не в списке разрешённых. Проверьте весь URL: в параметрах могут уходить данные."
