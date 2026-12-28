node --version
pnpm --version
uv --version

start-postgres
psql postgresql://postgres@localhost:5432/postgres -c 'create extension pgcrypto' -c 'select version()'
[[ $(psql -h localhost -U postgres -Atc 'show server_version') == 18.* ]]
start-postgres stop
start-postgres
psql postgresql://postgres@localhost:5432/postgres -c 'drop extension pgcrypto'
start-postgres stop

redis-server --daemonize yes
sleep 1
[[ $(redis-cli ping) == PONG ]]
redis-cli shutdown nosave

mkdir project && cd project
npm init -y
npm install "playwright@$(playwright --version | cut -d' ' -f2)"
cat >page.js <<'JS'
const { chromium } = require('playwright');
(async () => {
  const browser = await chromium.launch();
  const page = await browser.newPage();
  await page.setContent('<h1>hello</h1>');
  if (await page.textContent('h1') !== 'hello') process.exit(1);
  await page.screenshot({ path: 'page.png' });
  await browser.close();
})();
JS
node page.js
file page.png
# A project can need the Chromium of another Playwright.
npm install playwright@1.60.0
npx playwright install chromium
node page.js
