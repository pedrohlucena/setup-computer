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