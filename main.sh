# Dev

mkdir repos

curl -fsSL https://chatgpt.com/codex/install.sh | sh

curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.41.0/install.sh | bash

nvm install 24.14.0

# Install Docker https://docs.docker.com/engine/install/ubuntu/#installation-methods

# Branch name terminal
cat <<'EOF' >> ~/.bashrc

PS1='\[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[1;33m\]$(git branch --show-current 2>/dev/null | sed "s/.\+/ (&)/")\[\e[0m\]\$ '
EOF
source ~/.bashrc

# `gh` CLI install

(type -p wget >/dev/null || (sudo apt update && sudo apt install wget -y)) \
	&& sudo mkdir -p -m 755 /etc/apt/keyrings \
	&& out=$(mktemp) && wget -nv -O$out https://cli.github.com/packages/githubcli-archive-keyring.gpg \
	&& cat $out | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null \
	&& sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg \
	&& sudo mkdir -p -m 755 /etc/apt/sources.list.d \
	&& echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null \
	&& sudo apt update \
	&& sudo apt install gh -y

sudo apt update
sudo apt install gh

# `gh` login

gh auth login

# Config Git

git config --global user.name "Pedro Lucena"
git config --global user.email "pedrolucena.dev@gmail.com"