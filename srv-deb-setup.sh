#!/bin/bash
echo "--- install packages ---"
apt-get install zsh tmux btop curl git neovim 7zip

echo "--- install ohmyzsh ---"
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions

echo "--- change shell ---"
chsh -s $(which zsh)

echo "--- setup autorun tmux ---"
cat << EOF >> ~/.tmux_autorun.sh
#!/bin/bash
if [ -z "$TMUX" ]; then tmux attach || tmux new; fi
EOF
chmod +x ~/.tmux_autorun.sh

cat << EOF >> ~/.zshrc
export EDITOR=nvim
source ~/.tmux_autorun.sh
EOF

