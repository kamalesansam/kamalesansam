#!/usr/bin/env bash
# Save fresh copies of the GitHub stats cards into assets/cards.
# The README shows these saved copies, so a card service going down
# never leaves a broken image on the profile: if a service fails,
# the last good copy stays in place.
#
# Usage: scripts/update-cards.sh [github-username]

set -u

USER_NAME="${1:-kamalesansam}"
OUT="$(cd "$(dirname "$0")/.." && pwd)/assets/cards"
mkdir -p "$OUT"

STATS="https://github-stats-extended.vercel.app/api"
SUMMARY="https://github-profile-summary-cards.vercel.app/api/cards"
STREAK="https://streak-stats.demolab.com"
TROPHY_HOSTS="https://github-trophies.devomb.com https://trophy.ryglcloud.net https://github-profile-repo.vercel.app"

valid_svg() {
  grep -q "<svg" "$1" && ! grep -qiE "something went wrong|rate limit|deployment_|not found" "$1"
}

# fetch NAME URL [URL...]: try each URL up to three times, keep the old file on failure.
fetch() {
  local name="$1"; shift
  local tmp
  tmp="$(mktemp)"
  for url in "$@"; do
    for attempt in 1 2 3; do
      if curl -fsSL --max-time 60 -A "profile-cards/1.0" -o "$tmp" "$url" && valid_svg "$tmp"; then
        mv "$tmp" "$OUT/$name.svg"
        echo "updated $name"
        return 0
      fi
      sleep $((attempt * 5))
    done
  done
  rm -f "$tmp"
  echo "kept old $name (service did not answer)"
}

fetch stats "$STATS?username=$USER_NAME&show_icons=true&rank_icon=github&theme=tokyonight&hide_border=true"
fetch top-langs "$STATS/top-langs?username=$USER_NAME&layout=compact&langs_count=8&theme=tokyonight&hide_border=true"
fetch streak "$STREAK?user=$USER_NAME&theme=tokyonight&hide_border=true"
fetch profile-details "$SUMMARY/profile-details?username=$USER_NAME&theme=tokyonight"
fetch repos-per-language "$SUMMARY/repos-per-language?username=$USER_NAME&theme=tokyonight"
fetch most-commit-language "$SUMMARY/most-commit-language?username=$USER_NAME&theme=tokyonight"
fetch summary-stats "$SUMMARY/stats?username=$USER_NAME&theme=tokyonight"
fetch productive-time "$SUMMARY/productive-time?username=$USER_NAME&theme=tokyonight&utcOffset=5.5"

fetch skills "https://skillicons.dev/icons?i=py,ts,js,java,cpp,swift,kotlin,go,php,html,css,tailwind,react,nextjs,nodejs,express,fastapi,flask,astro,threejs,vite,pytorch,tensorflow,sklearn,opencv,docker,kubernetes,githubactions,git,github,vercel,supabase,postgres,mysql,redis,firebase,aws,gcp,linux,bash,vscode,figma,ps,ai&perline=15"

trophy_urls=()
for host in $TROPHY_HOSTS; do
  trophy_urls+=("$host/?username=$USER_NAME&theme=radical&no-frame=true&no-bg=true&column=4&margin-w=15&margin-h=15&rank=SECRET,SSS,SS,S,AAA,AA,A,B,C")
done
fetch trophies "${trophy_urls[@]}"
