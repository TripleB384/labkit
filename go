#!/bin/bash
# One-paste setup for the Linux+ labs. In the VM type:
#   curl -sL https://raw.githubusercontent.com/TripleB384/labkit/main/go | bash
set -e
echo "Setting up the Linux+ lab kit..."
command -v git >/dev/null || { sudo apt-get update -qq && sudo apt-get install -y -qq git; }
if [ -d "$HOME/labkit/.git" ]; then git -C "$HOME/labkit" pull -q
else git clone -q https://github.com/TripleB384/labkit "$HOME/labkit"; fi
chmod +x "$HOME/labkit/pp/pp"
sudo ln -sf "$HOME/labkit/pp/pp" /usr/local/bin/pp
bash "$HOME/labkit/u2.sh" >/dev/null
echo
echo "Done. Your lab helper is installed."
echo
echo "  pp 10        start lesson 10 (or 11, 12, 13, 14, 15)"
echo "  pp           show the step you're on"
echo "  pp check     check your work and go to the next step"
echo "  pp help      everything else"
echo
