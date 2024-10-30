'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"flutter_bootstrap.js": "33eaadd411907fc3022738e31d73bb14",
"version.json": "7d196e1256b3b9f9ed280f8e3fe37a6e",
"index.html": "0d460aeb339bc298fd0345ce25bc36d2",
"/": "0d460aeb339bc298fd0345ce25bc36d2",
"main.dart.js": "6ebb750ce79d77bb3a95a8ceb649965d",
"flutter.js": "f393d3c16b631f36852323de8e583132",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"manifest.json": "20e5c452b8665a67bd5cda934ed41995",
"assets/AssetManifest.json": "7473857a6a5fe56fea5e6ba43de137a7",
"assets/NOTICES": "1e575cc5df5b5082bf998d37bc00467f",
"assets/FontManifest.json": "1865a4e20fdf57fc22f6f352ba08cb89",
"assets/AssetManifest.bin.json": "a7d38296cd7b4f93c8603bedbdbdc2e5",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "e986ebe42ef785b27164c36a9abc7818",
"assets/packages/font_awesome_flutter/lib/fonts/fa-solid-900.ttf": "04f83c01dded195a11d21c2edf643455",
"assets/packages/font_awesome_flutter/lib/fonts/fa-regular-400.ttf": "f3307f62ddff94d2cd8b103daf8d1b0f",
"assets/packages/font_awesome_flutter/lib/fonts/fa-brands-400.ttf": "17ee8e30dde24e349e70ffcdc0073fb0",
"assets/packages/fluttertoast/assets/toastify.js": "56e2c9cedd97f10e7e5f1cebd85d53e3",
"assets/packages/fluttertoast/assets/toastify.css": "a85675050054f179444bc5ad70ffc635",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/AssetManifest.bin": "eb743d5f937b29394b97e08f0a352416",
"assets/fonts/MaterialIcons-Regular.otf": "c0ecb69beafb4bad3b359a5b7714a1f2",
"assets/assets/images/launch.png": "086c3bf5f41453bff5a3aa6841d33ff4",
"assets/assets/icons/ic_dot.svg": "1e9883dc3e352661f759b57d24f6f772",
"assets/assets/icons/ic_information.svg": "ff334eff70733390b00ac8157467e76a",
"assets/assets/icons/ic_manage.svg": "d1194421a4a36db493391250b5e69533",
"assets/assets/icons/ic-export-outline.svg": "1c2e9106a570f8565c46e26e6e66d1fa",
"assets/assets/icons/ic_add.svg": "eb0ca99922c07df23024d968504e57b6",
"assets/assets/icons/ic_no_data.svg": "ea416ac477e6f39da92e7e94bcead0d5",
"assets/assets/icons/ic_printer.svg": "b4cdb830f6c4ec9e23b83932a9ae34a3",
"assets/assets/icons/ic_calendar.svg": "b6450aef0e267bc2ee42378cd5a40da6",
"assets/assets/icons/ic_accept_quote.png": "aee145d3d31d61dcc5094986010739d4",
"assets/assets/icons/ic_drag.svg": "6da9733bb89b65a7f2f3fe1c871b87ae",
"assets/assets/icons/ic_step_up.svg": "89009eec55b8b3876f40397fd8ec2a6b",
"assets/assets/icons/ic_expand.svg": "541b339bcdb784e8128ecf9b6f1ea2af",
"assets/assets/icons/ic_step_down.svg": "c4566b7bc94222c6dcf8d1011f65eeaf",
"assets/assets/icons/ic_warning_error.svg": "91f123c34dab794debba5c357cf783ef",
"assets/assets/icons/ic_support.svg": "1123507163c7d92b33ddba4460f298b9",
"assets/assets/icons/ic_wallet.svg": "483b46ff45ab180a41a42aba39238448",
"assets/assets/icons/ic_help.svg": "876713752b20d14b2156573400f32142",
"assets/assets/icons/ic_part.svg": "2e364659bb9966cb811c3b5f56bf9975",
"assets/assets/icons/ic_app_icon.svg": "00334e19fad5ff4d1f7c64a1fdaac111",
"assets/assets/icons/ic_logo_jl.svg": "523d30c5898510bfb9e5ed91b9554a62",
"assets/assets/icons/ic_edit_invoice.svg": "acb4c442363cf8e8a881818dc864e216",
"assets/assets/icons/ic_pdf.svg": "c562fe2a9dfce0d04d67d1c62c963f02",
"assets/assets/icons/ic_logout.svg": "d4be90029abc994c578d8dc8d5ebfce2",
"assets/assets/fonts/OpenSans-SemiBold.ttf": "58fb53a79ecf1314a1f38bceb8b2a992",
"assets/assets/fonts/OpenSans-Light.ttf": "67090f15e31c78e9d1da28225cc08b24",
"assets/assets/fonts/OpenSans-Bold.ttf": "5112859ee40a5dfa527b3b4068ccd74d",
"assets/assets/fonts/OpenSans-Medium.ttf": "3df8f041f884b3fd7e14c8fd4c3d9a1d",
"assets/assets/fonts/OpenSans-Regular.ttf": "7df68ccfcb8ffe00669871052a4929c9",
"canvaskit/skwasm.js": "694fda5704053957c2594de355805228",
"canvaskit/skwasm.js.symbols": "262f4827a1317abb59d71d6c587a93e2",
"canvaskit/canvaskit.js.symbols": "48c83a2ce573d9692e8d970e288d75f7",
"canvaskit/skwasm.wasm": "9f0c0c02b82a910d12ce0543ec130e60",
"canvaskit/chromium/canvaskit.js.symbols": "a012ed99ccba193cf96bb2643003f6fc",
"canvaskit/chromium/canvaskit.js": "671c6b4f8fcc199dcc551c7bb125f239",
"canvaskit/chromium/canvaskit.wasm": "b1ac05b29c127d86df4bcfbf50dd902a",
"canvaskit/canvaskit.js": "66177750aff65a66cb07bb44b8c6422b",
"canvaskit/canvaskit.wasm": "1f237a213d7370cf95f443d896176460",
"canvaskit/skwasm.worker.js": "89990e8c92bcb123999aa81f7e203b1c"};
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
