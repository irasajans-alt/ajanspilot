// AjansPilot: çevrimdışıyken son açılan sayfayı gösterir; giriş ve veri istekleri hep internetten gelir.
const CACHE='ajanspilot-v1';
self.addEventListener('install',e=>self.skipWaiting());
self.addEventListener('activate',e=>e.waitUntil(self.clients.claim()));
self.addEventListener('fetch',e=>{
  const req=e.request;
  if(req.mode!=='navigate')return;
  e.respondWith(fetch(req).then(res=>{const copy=res.clone();caches.open(CACHE).then(c=>c.put('./',copy));return res;}).catch(()=>caches.match('./')));
});
