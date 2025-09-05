#!/bin/bash

ORG="your-org-name"
REPO="your-repo-name"
OUTPUT_DIR="repo_analysis_${ORG}_${REPO}"

mkdir -p $OUTPUT_DIR

echo "Starting gh api based collection for $ORG/$REPO"

gh api orgs/$ORG > $OUTPUT_DIR/organization.json

gh api --paginate orgs/$ORG/teams > $OUTPUT_DIR/teams.json


gh api --paginate "orgs/$ORG/members" > "$OUTPUT_DIR/members_basic.json"
gh api --paginate "orgs/$ORG/members" --jq '.[].login' | while read -r username; do
  echo "Fetching details for $username..."
  gh api "users/$username" > "$OUTPUT_DIR/users/user_${username}.json"
done

echo "Collecting repositories..."
gh api --paginate "orgs/$ORG/repos" > "$OUTPUT_DIR/repositories.json"