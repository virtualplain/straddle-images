[[ $(node --version) == "v$VARIANT."* ]]
pnpm --version
npm install --global cowsay
cowsay hello
mkdir project && cd project
npm init -y
pnpm add is-odd
node -e 'if (!require("is-odd")(3)) process.exit(1)'
# This package has C++ code, so it needs the compiler and Python.
mkdir ../native && cd ../native
npm init -y
npm install --build-from-source --foreground-scripts bufferutil
node -e 'require("bufferutil")'
