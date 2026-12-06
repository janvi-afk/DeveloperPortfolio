#!/usr/bin/env bash
# fetch_api.sh - call two REST APIs, check HTTP status, filter JSON with jq
# Usage: ./fetch_api.sh your-github-username
set -euo pipefail
USER_NAME="${1:?Usage: $0 <github-username>}"
cd "$(dirname "$0")"

status=$(curl -s -o github_profile.json -w '%{http_code}' "https://api.github.com/users/$USER_NAME")
echo "GitHub API HTTP status: $status"
[[ "$status" == "200" ]] || { echo "Request failed (404 = user not found)." >&2; exit 1; }
jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' github_profile.json

status=$(curl -s -o sample_posts.json -w '%{http_code}' https://jsonplaceholder.typicode.com/posts)
echo "JSONPlaceholder HTTP status: $status"
echo -n "Number of posts: "; jq length sample_posts.json
