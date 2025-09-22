#!/bin/bash

echo "Make sure this script is run from ~/vim-setup"
echo "This script is also only tested on Debian, so... yeah"
echo "Would you like to continue? (y/n)"
read answer

if [[ "$answer" != "y" && "$answer" != "Y" ]]; then
  echo "Exiting setup."
  exit 1
fi

echo "Removing nvim binary, if exists (if installed through apt or similar, uninstall it yourself!)..."
sudo rm -rf (which nvim)

echo "Adding nvim AppImage to ~/.local/bin and adding to PATH..."
mkdir -p ~/.local/bin
mv nvim ~/.local/bin/nvim
chmod +x ~/.local/bin/nvim
if ! grep -q 'export PATH="$HOME/.local/bin:$PATH"' ~/.bashrc; then
  echo 'export PATH="$HOME/.local/bin:$PATH"' >>~/.bashrc
fi

echo "Adding vim alias..."
if ! grep -q 'alias vim="nvim"' ~/.bashrc; then
  echo 'alias vim="nvim"' >>~/.bashrc
fi
source ~/.bashrc

echo "Open nvim and allow the default installation process to complete. When you're done, return here."

echo "Press Enter to continue..."
read

echo "Copying plugin directory..."
rm -rf ~/.config/nvim/lua/plugins
cp -r plugins ~/.config/nvim/lua/

echo 'All done! Open nvim and run ":Copilot auth" to authenticate Copilot and complete setup!'

exit 0
