cmake --version
python3 -m venv venv
venv/bin/pip --version
echo 'int main(void) { return 0; }' >main.c
cc -o main main.c -lssl -lcrypto -lsqlite3 -lffi -lz
./main
sqlite3 :memory: 'select 1'
for tool in curl fd file gdb git jq less nano ninja patch ps rg shellcheck ssh strace tmux tree unzip vi wget xz zip; do
	command -v "$tool"
done
[[ $PATH == "$HOME/.local/bin:"* ]]
