mkdir -p "$HOME"/DEVELOPMENT/{personal,work/{metering,spm,delorean,others}}
mkdir -p "$HOME"/.gitbin

# install zshell
cp ./home/.zshrc ~/.zshrc2
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# install homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# install other tools
brew update && brew install make
brew install --cask iterm2          # install iterm2 terminal app
brew install derailed/k9s/k9s -y      # install K9s for K8s
brew install pyenv
brew install zsh-autocomplete
brew install zsh-autosuggestions

# optional
brew install docker-compose
brew install --cask docker-desktop

# setup git aliases
git config --global alias.cob "checkout -b"
git config --global alias.st "status"
git config --global alias.co "checkout"
git config --global alias.cm "commit"
git config --global alias.po "push origin"
git config --global alias.browse "browse origin"
# Some worktree setup commands
git config --global alias.wta "worktree add"
git config --global alias.wtrm "worktree remove"

cp ./home/.vimrc ~/.vimrc2
cp ./home/.gitconfig ~/.gitconfig
cp ./home/.personal.gitconfig ~/.personal.gitconfig
cp ./home/.work.gitconfig ~/.work.gitconfig

# Generate SSH keys for perosnal Github and work email
chmod 700 "$HOME/.ssh"
printf "Enter your personal GitHub email for the RSA SSH key: "
read -r email
ssh-keygen -t rsa -b 4096 -C "$email" -f "$HOME/.ssh/ssh_personal_key" -N ""
echo "> Your PUBLIC key is: "
cat "$HOME/.ssh/ssh_personal_key.pub"

printf "Enter your work GitHub/Azure/etc WORK email for the RSA SSH key: "
read -r email
ssh-keygen -t rsa -b 4096 -C "$email" -f "$HOME/.ssh/ssh_work_key" -N ""
echo "> Your PUBLIC key is: "
 "$HOME/.ssh/ssh_work_key.pub"