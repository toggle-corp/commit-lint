#!/bin/bash
# Checks the PR commit messages with commitizen (cz check).
# Runs after entrypoint.sh, which fetches the __ci_base and __ci_pr refs.
set -euo pipefail

COMMITIZEN_VERSION="4.19.4"
RANGE="__ci_base..__ci_pr"

COMMIT_COUNT="$(git rev-list --count "${RANGE}")"
if [[ "${COMMIT_COUNT}" -eq 0 ]]; then
  echo "::notice::No commits in ${RANGE}; skipping Conventional Commits check."
  exit 0
fi

echo "Checking ${COMMIT_COUNT} commit(s) with commitizen ${COMMITIZEN_VERSION}"
uvx --from "commitizen==${COMMITIZEN_VERSION}" cz check --rev-range "${RANGE}"
