#!/usr/bin/env bash
set -euo pipefail

asdf plugin add flutter https://github.com/oae/asdf-flutter.git
asdf plugin add golang https://github.com/asdf-community/asdf-golang.git
asdf plugin add kubectl https://github.com/asdf-community/asdf-kubectl.git
asdf plugin add nodejs https://github.com/asdf-vm/asdf-nodejs.git
asdf plugin add pluto https://github.com/FairwindsOps/asdf-pluto.git
asdf plugin add pnpm https://github.com/jonathanmorley/asdf-pnpm.git
asdf plugin add python https://github.com/asdf-community/asdf-python.git
asdf plugin add rust https://github.com/asdf-community/asdf-rust.git
asdf plugin add terraform https://github.com/asdf-community/asdf-hashicorp.git
asdf plugin add yarn https://github.com/twuni/asdf-yarn.git

cd "$HOME"
asdf install
