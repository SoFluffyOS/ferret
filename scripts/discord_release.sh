#!/usr/bin/env bash
# Posts a published release to Discord: its name, its notes and a link.
#
#   scripts/discord_release.sh v0.8.0           posts it
#   scripts/discord_release.sh v0.8.0 --print   shows the message, posts nothing
#
# DISCORD_RELEASE_WEBHOOK is the channel's webhook URL. Whoever has it can
# post there, so it is a repository secret and never goes in a file.
set -euo pipefail

tag="${1:?Usage: scripts/discord_release.sh <tag> [--print]}"
repo="${GITHUB_REPOSITORY:-SoFluffyOS/ferret}"

release="$(gh release view "$tag" -R "$repo" --json name,body,url,isDraft,isPrerelease)"
if [ "$(jq -r .isDraft <<<"$release")" = true ]; then
  echo "$tag is still a draft: publish it first." >&2
  exit 1
fi

# Discord takes 4096 characters and headings down to ###. Longer notes stop
# at the end of a line, with a link to the rest.
message="$(jq '
  def shorten($max):
    if length <= $max then .
    else reduce split("\n")[] as $line ({text: "", full: false};
      if .full or ((.text + $line) | length) > $max then .full = true
      else .text += $line + "\n" end) | .text
    end;
  .url as $url
  | (.body
      | gsub("\r"; "")
      | split("\n")
      | map(select(startswith("> **Draft note") | not)
          | sub("^#### (?<area>.*)$"; "**\(.area)**"))
      | join("\n")
      | sub("\\s+$"; "")) as $notes
  | ($notes | shorten(3800)) as $shown
  | {
      content: "🦊 **\(.name)** is out\(if .isPrerelease then ", as a beta" else "" end)!",
      embeds: [{
        title: "What'\''s new, and downloads",
        url: $url,
        description: (if $shown == $notes then $notes
          else $shown + "\n[Read the rest](\($url))" end),
        color: 15105570
      }],
      allowed_mentions: {parse: []}
    }' <<<"$release")"

if [ "${2:-}" = --print ]; then
  printf '%s\n' "$message"
  exit 0
fi

webhook="${DISCORD_RELEASE_WEBHOOK:?Set the DISCORD_RELEASE_WEBHOOK secret to the channel webhook URL}"
curl --fail-with-body --silent --show-error --max-time 30 --retry 3 \
  -H 'Content-Type: application/json' --data-binary @- "$webhook" <<<"$message"
echo "Posted $tag to Discord."
