[[ $(command -v python3) == /usr/local/bin/python3 ]]
python --version
# The modules that need a library of the system.
python3 -c 'import bz2, ctypes, curses, dbm.gnu, lzma, readline, sqlite3, ssl, tkinter, uuid, zlib; from compression import zstd'
pip install --user cowsay
cowsay -t hello
uv tool install ruff
ruff --version
uv init project && cd project
uv add requests
uv run python -c 'import requests'
[[ $(uv run python -c 'import sys; print(sys.base_prefix)') == /usr/local ]]
# These two compile C code.
uv pip install --no-binary :all: psycopg2 markupsafe
uv run --no-sync python -c 'import psycopg2, markupsafe'
