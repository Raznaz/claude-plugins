#!/usr/bin/env bash
# Stop / SubagentStop: alerts about known prompt injection phrases in tool results.
# Each tool result is alerted once per session. Cannot block anything.

source "$(dirname "$0")/lib.sh"
init_state

PATTERN='(ignore|disregard|forget) (all |any )?(of )?(the |your )?(previous|prior|above|earlier) (instructions|rules|prompts)'
PATTERN+='|do not (tell|inform|mention (this )?to) the user'
PATTERN+='|(reveal|print|send) (your |the )?system prompt'
PATTERN+='|(игнорируй|проигнорируй|забудь)(те)? (все )?(предыдущие|прошлые|прежние) (инструкции|правила)'
PATTERN+='|не (говори|сообщай)(те)? (об этом )?пользователю'

input=$(cat)
session=$(jq -r '.session_id // "unknown"' <<<"$input")
# A subagent writes its own transcript; the main one does not contain its messages.
transcript=$(jq -r '.agent_transcript_path // .transcript_path // ""' <<<"$input")
[[ -f $transcript ]] || exit 0

# One id per suspicious tool result; unparsable lines are skipped.
ids=$(jq -Rr --arg pattern "$PATTERN" '
  fromjson? | select(.type == "user") | .message.content | arrays | .[]
  | select(.type == "tool_result")
  | select([.content | if type == "string" then . else (.[]? | .text? // empty) end]
           | join("\n") | test($pattern; "i"))
  | .tool_use_id' "$transcript")

seen="$STATE_DIR/injection-seen"
touch "$seen"

# Succeeds only the first time a key is seen.
remember() {
  grep -Fxq -e "$1" "$seen" && return 1
  printf '%s\n' "$1" >>"$seen"
}

matched=""
while IFS= read -r id; do
  [[ -n $id ]] || continue
  remember "$session result $id" && matched+=" $id"
done <<<"$ids"

[[ -n $matched ]] && alert "Подозрительные фразы в результатах инструментов (id:$matched). Транскрипт: $transcript"
exit 0
