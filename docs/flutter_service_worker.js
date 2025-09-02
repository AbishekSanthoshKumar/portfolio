'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "346a3a1d449455bae76ec76010982fca",
"assets/AssetManifest.bin.json": "0d6e4e8402f7bab5c8951b89498e4ef7",
"assets/AssetManifest.json": "c8885edc8581bdae81a6833aaefe824c",
"assets/assets/ChatGPT_Image_Aug_27__2025__10_45_32_PM-removebg-preview%2520(1).png": "350a0e531dd5e52019932e5a10e23804",
"assets/assets/profile.png": "54b8c91ae32449fe75df7aeadeb13aa0",
"assets/assets/projects/exp0.png": "d43850ded955874036b6fce4f5c5d292",
"assets/assets/projects/exp1.png": "84c88c4f993c65809386b29711bc560e",
"assets/assets/projects/exp2.png": "01b99c0b25ca38c26cc0ae778c7a3d59",
"assets/assets/projects/foodiyo0.png": "3cb7987d830fc0019add2581f7464638",
"assets/assets/projects/foodiyo1.png": "bc62370d94d47d986ffe0e781e146bbc",
"assets/assets/projects/foodiyo2.png": "61663551f97e1eae5a9e2be48098f767",
"assets/assets/projects/foodiyo3.png": "3acac0888095d2d4bd46f2b78c20b0eb",
"assets/assets/projects/foodiyo4.png": "934de62072b9b7194b33b4dbc71a982e",
"assets/assets/projects/lope0.png": "f728e9c8de6219b485193c49e85bfead",
"assets/assets/projects/lope1.png": "81c112b40a2a2e91365c394b97fc4411",
"assets/assets/projects/lope2.png": "ea48e5c28b714e1b04a026a6cc13f36a",
"assets/assets/projects/lope3.png": "9a73cae9dfd0cada840f5ea26045a2c6",
"assets/assets/projects/lope4.png": "f8bead58c42e8c0a24253a2d2c76e192",
"assets/assets/projects/selorce0.png": "482960d941b3fbd3a9b71426c27b7339",
"assets/assets/projects/selorce1.png": "b93768dd9bf9bc3f018e03f5cd5746b5",
"assets/assets/projects/selorce2.png": "e0a29b1702e0b839f40cfdf1ff4c1596",
"assets/assets/projects/selorce3.png": "554be0219b734e2fb836cb6717a3898f",
"assets/assets/projects/selorce5.png": "d7b1132656661facf435600de8d62aee",
"assets/assets/projects/selorce6.png": "19210a440390936a61258f8855ad2228",
"assets/assets/projects/selorce7.png": "77a0c7602bdf10b51be3a75c0942e758",
"assets/assets/projects/vl0.png": "cfaca0446dcc2eead7276c50a734da49",
"assets/assets/projects/vl1.png": "9c20ed31663d22d4e65a19c7502098a9",
"assets/assets/projects/vl2.png": "63894b48c2832f4c790486852f6cc5df",
"assets/assets/projects/vl3.png": "2c7916b5d8332238a534f2ce256a0cb3",
"assets/assets/projects/vl5.png": "c6845218de618ab6391c1fea08a71813",
"assets/assets/projects/vl6.png": "839537c7505c1a5aa3962f1dee31bf1c",
"assets/assets/projects/vl7.png": "5f189163e2bfd5a122c2a3acf955db7c",
"assets/assets/projects/vla0.png": "6bdeaff321465b69d8b0da69e13be872",
"assets/assets/projects/vla1.png": "c46251ad58f6960e15f568b1a777ff05",
"assets/assets/projects/vla2.png": "90e98e1d4ea69beec094e01c84873220",
"assets/assets/projects/vla3.png": "08b379ff7965207d1231921ee7b120cd",
"assets/assets/projects/vld0.png": "79432de31225c7538180c319da623aae",
"assets/assets/projects/vld1.png": "572a3141b079c92aa42c5457cdff2b9b",
"assets/assets/projects/vld2.png": "9bb44fc70956ec64ebf49c1ad085a8f5",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/fonts/MaterialIcons-Regular.otf": "a8dea456a7444c25d4abd9c447af3022",
"assets/NOTICES": "2958f70ef994ecfb6410430f5e0d586b",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"canvaskit/canvaskit.js": "140ccb7d34d0a55065fbd422b843add6",
"canvaskit/canvaskit.js.symbols": "58832fbed59e00d2190aa295c4d70360",
"canvaskit/canvaskit.wasm": "07b9f5853202304d3b0749d9306573cc",
"canvaskit/chromium/canvaskit.js": "5e27aae346eee469027c80af0751d53d",
"canvaskit/chromium/canvaskit.js.symbols": "193deaca1a1424049326d4a91ad1d88d",
"canvaskit/chromium/canvaskit.wasm": "24c77e750a7fa6d474198905249ff506",
"canvaskit/skwasm.js": "1ef3ea3a0fec4569e5d531da25f34095",
"canvaskit/skwasm.js.symbols": "0088242d10d7e7d6d2649d1fe1bda7c1",
"canvaskit/skwasm.wasm": "264db41426307cfc7fa44b95a7772109",
"canvaskit/skwasm_heavy.js": "413f5b2b2d9345f37de148e2544f584f",
"canvaskit/skwasm_heavy.js.symbols": "3c01ec03b5de6d62c34e17014d1decd3",
"canvaskit/skwasm_heavy.wasm": "8034ad26ba2485dab2fd49bdd786837b",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "888483df48293866f9f41d3d9274a779",
"flutter_bootstrap.js": "8737ab1356dc1da02bc83bcab087493b",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "bf1e45747974a42ebcf850f57cc46223",
"/": "bf1e45747974a42ebcf850f57cc46223",
"main.dart.js": "cb4a785cfa18124f23cbb4401b436556",
"manifest.json": "d8fe34f7ae4c072a77b924e01dac8a50",
"version.json": "9b818ca9511483c901bed1545384376c"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
