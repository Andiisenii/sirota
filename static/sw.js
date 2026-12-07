/* Sirota — service worker (PWA / offline).
 *
 * Scope: "/" (servohet nga /sw.js me header Service-Worker-Allowed: /).
 *
 * Rregullat:
 *  - Asnjëherë nuk ruhet faqe e provit (/exam/...) — provi ka afat dhe dinamikë.
 *  - Statikat (css/js/font/ilustrime) → cache-first.
 *  - Faqet e leksioneve (/lesson/..., /course/...) → network-first me fallback
 *    te cache-i (leksionet mbeten të hapshme edhe pa internet).
 *  -gjithçka tjetër → vetëm network.
 *  - Mesazhi "clear-pages" pastron cache-in e faqeve (p.sh. pas logout-it).
 */
var STATIC_CACHE = "sirota-static-v1";
var PAGE_CACHE = "sirota-pages-v1";

var STATIC_ASSETS = [
  "/static/css/main.css",
  "/static/css/fonts.css",
  "/static/css/exam.css",
  "/static/js/main.js",
  "/static/js/theme.js",
  "/static/img/logo.svg",
  "/static/manifest.webmanifest",
  "/static/offline.html"
];

self.addEventListener("install", function (event) {
  event.waitUntil(
    caches.open(STATIC_CACHE).then(function (cache) {
      return cache.addAll(STATIC_ASSETS).catch(function () {
        return null;
      });
    }).then(function () {
      return self.skipWaiting();
    })
  );
});

self.addEventListener("activate", function (event) {
  event.waitUntil(
    caches.keys().then(function (keys) {
      return Promise.all(keys.map(function (key) {
        if (key !== STATIC_CACHE && key !== PAGE_CACHE) {
          return caches.delete(key);
        }
        return null;
      }));
    }).then(function () {
      return self.clients.claim();
    })
  );
});

function isStaticAsset(url) {
  return url.pathname.indexOf("/static/") === 0;
}

function isCacheablePage(url) {
  return url.pathname.indexOf("/lesson/") === 0 ||
         url.pathname.indexOf("/course/") === 0;
}

self.addEventListener("fetch", function (event) {
  var request = event.request;
  if (request.method !== "GET") { return; }

  var url;
  try {
    url = new URL(request.url);
  } catch (err) {
    return;
  }
  if (url.origin !== self.location.origin) { return; }
  /* Faqet e provit nuk ruhen kurrë. */
  if (url.pathname.indexOf("/exam/") === 0) { return; }

  if (isStaticAsset(url)) {
    event.respondWith(
      caches.match(request).then(function (hit) {
        if (hit) { return hit; }
        return fetch(request).then(function (response) {
          if (response && response.status === 200 && response.type === "basic") {
            var copy = response.clone();
            caches.open(STATIC_CACHE).then(function (cache) {
              cache.put(request, copy);
            });
          }
          return response;
        }).catch(function () {
          return caches.match("/static/offline.html");
        });
      })
    );
    return;
  }

  if (request.mode === "navigate" && isCacheablePage(url)) {
    event.respondWith(
      fetch(request).then(function (response) {
        if (response && response.status === 200) {
          var copy = response.clone();
          caches.open(PAGE_CACHE).then(function (cache) {
            cache.put(request, copy);
          });
        }
        return response;
      }).catch(function () {
        return caches.match(request).then(function (hit) {
          if (hit) { return hit; }
          return caches.match("/static/offline.html");
        });
      })
    );
  }
});

/* Mesazhi nga faqja (pas logout-it → pastro faqet e ruajtura). */
self.addEventListener("message", function (event) {
  if (event.data && event.data.type === "clear-pages") {
    event.waitUntil(caches.delete(PAGE_CACHE));
  }
});
