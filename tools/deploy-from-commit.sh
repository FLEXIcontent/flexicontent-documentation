#!/usr/bin/env bash
# Build the documentation from a commit of the local `main` branch, then
# hand over a ready-to-copy `build/` directory. The copy to the web server
# is deliberately manual.
#
# Usage:
#   tools/deploy-from-commit.sh [commit] [destination] [--delete]
#
#   commit       Commit, tag or ref to deploy (default: main)
#   destination  Optional rsync destination, e.g. user@host:/var/www/html/_documentation_notes/
#   --delete     Allow rsync to delete files in destination that are not in build/
#
# Examples:
#   tools/deploy-from-commit.sh main
#   tools/deploy-from-commit.sh c512cdd
#   tools/deploy-from-commit.sh main user@srv:/var/www/html/_documentation_notes/
#   tools/deploy-from-commit.sh main user@srv:/var/www/html/_documentation_notes/ --delete

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SITE_DIR="${FLEXI_SITE_DIR:-/home/yannick/www/flexi-documentation/website}"
COMMIT_REF="${1:-main}"
DEST="${2:-}"
ALLOW_DELETE="${3:-}"

if [[ ! -d "$SITE_DIR" ]]; then
  echo "Site de build introuvable : $SITE_DIR (définir FLEXI_SITE_DIR)" >&2
  exit 1
fi

cd "$REPO_ROOT"

if ! git show-ref --verify --quiet refs/heads/main; then
  echo "Branche locale main introuvable dans $REPO_ROOT" >&2
  exit 1
fi

COMMIT_SHA="$(git rev-parse --verify "${COMMIT_REF}^{commit}")"

# The request is specifically "from a commit on this branch": refuse commits
# that are not reachable from main.
if ! git merge-base --is-ancestor "$COMMIT_SHA" main; then
  echo "$COMMIT_REF n'est pas un commit de main" >&2
  exit 1
fi

SHORT="$(git rev-parse --short=12 "$COMMIT_SHA")"
BUILD_DIR="$(dirname "$SITE_DIR")/build-from-commit-$SHORT"

echo "==> Commit : $SHORT ($(git log -1 --format=%s "$COMMIT_SHA"))"
echo "==> Source isolée : $BUILD_DIR"

rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"

# Extract the exact commit (sources and configuration only) into an isolated
# directory inside the DDEV mount, so the working copy is never modified.
git archive "$COMMIT_SHA" | tar -x -C "$BUILD_DIR"

# Reuse the installed dependencies of the working site (no npm on the host).
# Relative symlink so it resolves both on the host and inside the DDEV container.
ln -s ../website/node_modules "$BUILD_DIR/node_modules"

# Docusaurus builds both locales (en + fr) in this directory.
CONTAINER_DIR="/var/www/html/$(basename "$BUILD_DIR")"
(
  cd "$(dirname "$SITE_DIR")"
  ddev exec --dir "$CONTAINER_DIR" npm run build
)

OUTPUT="$BUILD_DIR/build"
if [[ ! -f "$OUTPUT/index.html" ]]; then
  echo "Build terminé mais $OUTPUT/index.html est absent" >&2
  exit 1
fi

echo
echo "Build prêt : $OUTPUT"
echo "Copie manuelle vers le serveur (chemin servi sous /_documentation_notes/) :"
echo "  rsync -av $OUTPUT/ user@host:/var/www/html/_documentation_notes/"
echo "  # ajouter --delete pour supprimer les anciens fichiers distants"

if [[ -n "$DEST" ]]; then
  echo "==> Copie vers $DEST"
  if [[ "$ALLOW_DELETE" == "--delete" ]]; then
    rsync -av --delete "$OUTPUT/" "$DEST"
  else
    rsync -av "$OUTPUT/" "$DEST"
  fi
fi
