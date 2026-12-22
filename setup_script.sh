#!/bin/bash

# Pass step names to skip, e.g. ./setup_script.sh pyenv docker-compose
skip_steps=" $* "
step() {
    if [[ "$skip_steps" == *" --defaults-only "* && "$1" != defaults && "$1" != restart ]]; then
        return 1
    fi
    if [[ "$skip_steps" == *" $1 "* ]]; then
        echo "Skipping $1..."
        return 1
    fi
    echo "$2"
}

if step directories "Creating development directories..."; then
    mkdir -p "$HOME"/DEVELOPMENT/{personal,work/{metering,spm,delorean,others}}
    mkdir -p "${XDG_DATA_HOME:-$HOME/.local/share}/zsh"
fi

if step oh-my-zsh "Checking Oh My Zsh..."; then
    if [ ! -d "$HOME/.oh-my-zsh" ]; then
        echo "Installing Oh My Zsh..."
        sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc
    fi
fi

if step p10k "Setting up Powerlevel10k..."; then
    theme_dir="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
    if [ ! -f "$theme_dir/powerlevel10k.zsh-theme" ]; then
        echo "Installing the Powerlevel10k theme..."
        git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$theme_dir"
    fi
    if [ -f "$theme_dir/powerlevel10k.zsh-theme" ]; then
        echo "Copying Powerlevel10k settings..."
        cp ./home/.p10k.zsh ~/.p10k.zsh
    else
        echo "Powerlevel10k unavailable. Skipping theme settings."
    fi
fi

if step zsh-config "Copying Zsh settings..."; then
    cp ./home/zshrc ~/.zshrc
fi

if step admin "Requesting admin access for Homebrew and Docker Desktop..."; then
    sudo -v || echo "Admin access unavailable. Continuing..."
fi

if step homebrew "Checking Homebrew..."; then
    if ! command -v brew >/dev/null; then
        echo "Installing Homebrew..."
        NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
    fi
fi

if step make "Updating Homebrew and installing Make..."; then
    brew update && brew install -y make
fi

if step fonts "Installing Powerlevel10k fonts..."; then
    if [ ! -s "$HOME/Library/Fonts/MesloLGS NF Regular.ttf" ]; then
        brew install -y --cask font-meslo-for-powerlevel10k
    fi
fi

if step iterm2 "Installing iTerm2..."; then
    brew install -y --cask iterm2
    echo "Applying iTerm2 colors and font to the default profile..."
    /usr/bin/python3 ./iterm_theme.py
    echo "If iTerm2 is running, quit and reopen it to load the colors."
fi

if step login-shell "Checking the default login shell..."; then
    if [ "$SHELL" != /bin/zsh ]; then
        echo "Setting Zsh as the default login shell..."
        chsh -s /bin/zsh || echo "Could not change the login shell. Continuing..."
    fi
fi

if step vscode "Installing Visual Studio Code and the code command..."; then
    brew install -y --cask visual-studio-code
    code_cli="/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"
    if ! command -v code >/dev/null && [ -x "$code_cli" ]; then
        echo "Linking the code command in /usr/local/bin..."
        if [ -w /usr/local/bin ]; then
            ln -s "$code_cli" /usr/local/bin/code
        else
            sudo mkdir -p /usr/local/bin && sudo ln -s "$code_cli" /usr/local/bin/code
        fi
    fi
    code --version || echo "Could not verify the code command. Continuing..."
    echo "Copying VS Code settings and keybindings..."
    vscode_dir="$HOME/Library/Application Support/Code/User"
    mkdir -p "$vscode_dir"
    cp ./home/vscode/settings.json ./home/vscode/keybindings.json "$vscode_dir/"
fi

if step k9s "Installing K9s..."; then
    brew install -y derailed/k9s/k9s
fi

if step pyenv "Installing pyenv..."; then
    brew install -y pyenv
fi

if step zsh-autocomplete "Installing Zsh autocomplete..."; then
    brew install -y zsh-autocomplete
fi

if step zsh-autosuggestions "Installing Zsh autosuggestions..."; then
    brew install -y zsh-autosuggestions
fi

if step docker-compose "Installing Docker Compose..."; then
    brew install -y docker-compose
fi

if step docker-desktop "Installing Docker Desktop..."; then
    brew install -y --cask docker-desktop
fi

if step git-aliases "Setting up Git aliases..."; then
    git config --global alias.cob "checkout -b"
    git config --global alias.st "status"
    git config --global alias.co "checkout"
    git config --global alias.cm "commit"
    git config --global alias.po "push origin"
    git config --global alias.browse "browse origin"
    # Some worktree setup commands
    git config --global alias.wta "worktree add"
    git config --global alias.wtrm "worktree remove"
fi

if step git-browse "Installing git-browse..."; then
    mkdir -p "$HOME/.gitbin"
    install -m 755 ./home/gitbin/git-browse "$HOME/.gitbin/git-browse"
fi

if step configs "Copying Vim and Git settings..."; then
    cp ./home/.vimrc ~/.vimrc
    cp ./home/.gitconfig ~/.gitconfig
    cp ./home/.personal.gitconfig ~/.personal.gitconfig
    cp ./home/.work.gitconfig ~/.work.gitconfig
fi

if step ssh "Checking SSH keys..."; then
    mkdir -p "$HOME/.ssh"
    chmod 700 "$HOME/.ssh"
    echo "Copying SSH config..."
    install -m 600 ./home/ssh/config "$HOME/.ssh/config"
    for account in personal work; do
        key="$HOME/.ssh/ssh_${account}_key"
        if [ -e "$key" ] || [ -e "$key.pub" ]; then
            echo "Skipping existing $account SSH key."
            continue
        fi

        printf "Enter your %s email for the RSA SSH key (Enter to skip): " "$account"
        read -r email || continue
        [ -n "$email" ] || continue
        echo "Generating $account SSH key..."
        ssh-keygen -t rsa -b 4096 -C "$email" -f "$key" -N "" || continue
        echo "> Your PUBLIC key is:"
        cat "$key.pub"
    done
fi

# Run ./setup_script.sh --defaults-only to retry just the macOS preferences.
set_pref() {
    local saved
    if defaults ${5:-} write "$1" "$2" "$3" "$4" && saved=$(defaults ${5:-} read "$1" "$2"); then
        echo "$2 saved as $saved (requested $4)"
    else
        echo "Failed to set or read $2" >&2
    fi
}

if step defaults "Setting up keyboard, mouse, Finder and menu bar preferences..."; then
    set_pref com.apple.finder AppleShowAllFiles -bool true                    # Always show dotfiles in Finder
    set_pref com.apple.finder _FXShowPosixPathInTitle -bool true              # Always show dotfiles in Finder
    set_pref com.apple.finder ShowPathbar -bool true                          # Always show full path in Finder (title bar & bottom path bar)
    set_pref NSGlobalDomain _HIHideMenuBar -bool true                         # Automatically hide the top menu bar
    set_pref com.apple.controlcenter ScreenMirroring -int 18 -currentHost     # Display Screen Mirroring / Display settings in the top menu bar
    set_pref com.apple.airplay showInMenuBarIfPresent -bool true
    set_pref NSGlobalDomain com.apple.swipescrolldirection -bool false        # Set scroll to non-natural (scroll up = moves up)
    set_pref NSGlobalDomain KeyRepeat -int 2
    set_pref NSGlobalDomain InitialKeyRepeat -int 15                          # Set key repetition delay to minimum
    set_pref NSGlobalDomain com.apple.trackpad.scaling -float 2.5             # Set cursor speed to fast, but not the fastest
    set_pref NSGlobalDomain com.apple.mouse.scaling -float 2.5
    if ! defaults read com.apple.HIToolbox AppleEnabledInputSources 2>/dev/null | grep -q 'Bulgarian - Phonetic'; then
        defaults write com.apple.HIToolbox AppleEnabledInputSources -array-add '<dict>
            <key>InputSourceKind</key><string>Keyboard Layout</string>
            <key>KeyboardLayout ID</key><integer>19529</integer>
            <key>KeyboardLayout Name</key><string>Bulgarian - Phonetic</string>
        </dict>'
    fi
    defaults read com.apple.HIToolbox AppleEnabledInputSources | grep 'Bulgarian - Phonetic' || echo "Keyboard layout missing."
    set_pref -g TISRomanSwitchState -int 1
fi

if step restart "Restarting Finder, Control Center and SystemUIServer..."; then
    killall Finder ControlCenter SystemUIServer
fi

if [[ -t 0 && -t 1 ]] && step reload "Starting Zsh with the updated settings..."; then
    exec /bin/zsh -il
fi
