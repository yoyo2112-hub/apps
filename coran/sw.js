/* Quran web — offline shell. Audio lives in IndexedDB, not here. */
const CACHE = 'quran-web-v2';
const OLD_CACHES = ['quran-web-v1'];
const SHELL = ['./', './index.html', './manifest.webmanifest'];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE).then(c => c.addAll(SHELL)).then(() => self.skipWaiting()));
});

self.addEventListener('activate', e => {
  e.waitUntil((async () => {
    let hadOld = false;
    for (const k of OLD_CACHES) { if (await caches.has(k)) hadOld = true; }
    const ks = await caches.keys();
    await Promise.all(ks.filter(k => k !== CACHE).map(k => caches.delete(k)));
    await self.clients.claim();
    /* Someone who already had the previous version: reload their tab once so they see it now. */
    if (hadOld) {
      const cs = await self.clients.matchAll({ type: 'window' });
      cs.forEach(c => { c.navigate(c.url).catch(() => {}); });
    }
  })());
});

self.addEventListener('fetch', e => {
  const req = e.request;
  if (req.method !== 'GET') return;
  const url = new URL(req.url);
  if (url.origin !== location.origin) return;   /* audio + timings go straight to the CDN */

  /* Pages: network first, so a new version shows on the next load; cache is the offline fallback. */
  if (req.mode === 'navigate') {
    e.respondWith(
      fetch(req).then(res => {
        const copy = res.clone();
        caches.open(CACHE).then(c => c.put('./index.html', copy));
        return res;
      }).catch(() => caches.match('./index.html').then(r => r || caches.match('./')))
    );
    return;
  }
  /* Static files: cache first. */
  e.respondWith(caches.match(req).then(r => r || fetch(req).then(res => {
    if (res.ok) { const copy = res.clone(); caches.open(CACHE).then(c => c.put(req, copy)); }
    return res;
  })));
});
