# The user of a microVM is not root, so what the user installs goes to the home directory. These directories get
# the programs of: npm install -g, pip install --user, uv tool install, cargo install and go install.
export NPM_CONFIG_PREFIX="$HOME/.local"
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$HOME/go/bin:$PATH"
