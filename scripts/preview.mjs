import { createServer } from 'node:http'
import { readFile, stat } from 'node:fs/promises'
import { extname, relative, resolve, sep } from 'node:path'

const root = resolve('.vuepress/dist')
const types = {
  '.css': 'text/css; charset=utf-8', '.html': 'text/html; charset=utf-8',
  '.ico': 'image/x-icon', '.jpeg': 'image/jpeg', '.jpg': 'image/jpeg',
  '.js': 'text/javascript; charset=utf-8', '.json': 'application/json; charset=utf-8',
  '.png': 'image/png', '.svg': 'image/svg+xml', '.webp': 'image/webp', '.xml': 'application/xml; charset=utf-8',
}

createServer(async (request, response) => {
  try {
    const pathname = decodeURIComponent(new URL(request.url, 'http://localhost').pathname)
    let file = resolve(root, `.${pathname}`)
    const rel = relative(root, file)
    if (rel === '..' || rel.startsWith(`..${sep}`)) {
      response.writeHead(403).end('Forbidden')
      return
    }
    try {
      if ((await stat(file)).isDirectory()) file = resolve(file, 'index.html')
    } catch {
      if (!extname(file)) file += '.html'
    }
    const body = await readFile(file)
    response.writeHead(200, { 'content-type': types[extname(file)] ?? 'application/octet-stream' })
    response.end(body)
  } catch {
    try {
      const body = await readFile(resolve(root, '404.html'))
      response.writeHead(404, { 'content-type': 'text/html; charset=utf-8' }).end(body)
    } catch {
      response.writeHead(404).end('Not found')
    }
  }
}).listen(Number(process.env.PORT ?? 4173), '127.0.0.1', () => {
  console.log(`Preview: http://localhost:${process.env.PORT ?? 4173}`)
})
