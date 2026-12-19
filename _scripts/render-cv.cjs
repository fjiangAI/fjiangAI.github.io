// Run after Jekyll. Print the same HTML and CSS as /cv/ without a web server.
const { chromium } = require('playwright-core')
const fs = require('node:fs')
const path = require('node:path')
const assert = require('node:assert/strict')

const root = path.resolve(process.argv[2] || '_site')
const output = path.resolve(process.argv[3] || 'assets/Curriculum_Vitae.pdf')
const origin = 'https://preview.invalid'

async function main() {
  const browser = await chromium.launch(process.env.CHROME_PATH
    ? { executablePath: process.env.CHROME_PATH }
    : { channel: 'chrome' })
  try {
    const page = await browser.newPage({ javaScriptEnabled: false })
    // Only serve the three local resources used for printing. No remote requests.
    const resources = new Map([
      ['/cv/', 'cv/index.html'],
      ['/assets/css/academic.css', 'assets/css/academic.css'],
      ['/images/signal.svg', 'images/signal.svg']
    ])
    await page.route('**/*', route => {
      const url = new URL(route.request().url())
      const file = resources.get(url.pathname)
      return url.origin === origin && file
        ? route.fulfill({ path: path.join(root, file) })
        : route.abort()
    })
    await page.emulateMedia({ media: 'print' })
    await page.goto(origin + '/cv/')
    await page.evaluate(() => document.fonts.ready)
    assert.equal(await page.locator('html').getAttribute('lang'), 'en')
    assert.ok((await page.locator('.cv h1').innerText()).trim(), 'Missing CV name')
    assert.ok(await page.locator('.cv dl dd').count(), 'Empty CV timeline')
    assert.ok(await page.locator('header .bar').isHidden(), 'Print styles missing')
    const text = await page.locator('main').innerText()
    assert.doesNotMatch(text, /Liquid (error|exception)|[{][{%]/)
    const pdf = await page.pdf({ format: 'A4', preferCSSPageSize: true, printBackground: true })
    assert.ok(pdf.length > 10000 && pdf.subarray(0, 5).toString() === '%PDF-')
    // Chromium includes the clock even when page content has not changed.
    // Compare without the timestamps but always write an intact original PDF.
    const comparable = bytes => bytes.toString('latin1')
      .replace(/\/(CreationDate|ModDate) \(D:[^)]*\)/g, '')
    const tracked = path.resolve('assets/Curriculum_Vitae.pdf')
    const previous = fs.existsSync(tracked) && fs.readFileSync(tracked)
    const same = previous && comparable(previous) === comparable(pdf)
    fs.mkdirSync(path.dirname(output), { recursive: true })
    fs.writeFileSync(output, same ? previous : pdf)
    console.log(same ? 'Unchanged' : 'Generated', output)
  } finally {
    await browser.close()
  }
}
main().catch(error => { console.error(error); process.exitCode = 1 })
