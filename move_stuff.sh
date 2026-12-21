#!/bin/bash

set -e

ASTRO_DIR="astro_7"

if [[ "$1" == "repo2config" ]]; then
  echo "Moving stuff from repo to configuration folder..."
  cp -r "./$ASTRO_DIR"/* ~/.config/nvim/
  echo "Done!"
elif [[ "$1" == "config2repo" ]]; then
  echo "Moving stuff from configuration folder to repo..."
  cp -r ~/.config/nvim/* "./$ASTRO_DIR"/
  echo "Done!"
else
  echo "Use repo2config or config2repo!"
fi
