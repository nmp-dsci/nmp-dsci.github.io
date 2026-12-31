/* media.js: enhancement only, under 3 KB. Every caption, link and still works without it.
   Loops play only while at least half on screen, each gets a pause button, and under
   reduced motion they hold their poster until asked. A film swaps its poster for a player
   only on a click, so nothing third-party loads before one (D10). */
(function () {
  var reduce = window.matchMedia && matchMedia('(prefers-reduced-motion: reduce)');
  function still() { return reduce && reduce.matches; }

  function play(v) {
    if (v.dataset.user === 'paused' || still()) return;
    if (v.preload === 'none') v.preload = 'auto';
    var p = v.play();
    if (p && p.catch) p.catch(function () {});
  }

  function label(v, b) {
    var on = !v.paused;
    b.textContent = on ? '❚❚' : '▶';
    b.setAttribute('aria-label', on ? 'Pause the loop' : 'Play the loop');
  }

  var io = 'IntersectionObserver' in window ? new IntersectionObserver(function (es) {
    es.forEach(function (e) {
      var v = e.target;
      if (e.isIntersecting && e.intersectionRatio >= 0.5) play(v); else v.pause();
    });
  }, { threshold: [0, 0.5] }) : null;

  document.querySelectorAll('video[data-loop]').forEach(function (v) {
    var b = v.parentNode.querySelector('[data-loop-ctl]');
    if (b) {
      b.hidden = false;
      v.addEventListener('play', function () { label(v, b); });
      v.addEventListener('pause', function () { label(v, b); });
      b.addEventListener('click', function () {
        if (v.paused) { v.dataset.user = ''; if (v.preload === 'none') v.preload = 'auto'; v.play(); }
        else { v.dataset.user = 'paused'; v.pause(); }
      });
      label(v, b);
    }
    if (io) io.observe(v); else play(v);
  });

  document.querySelectorAll('a[data-film]').forEach(function (a) {
    a.addEventListener('click', function (ev) {
      ev.preventDefault();
      var box = a.parentNode, src = a.getAttribute('href'), el;
      var yt = /(?:youtube\.com\/watch\?v=|youtu\.be\/)([\w-]{6,})/.exec(src);
      if (yt) {
        el = document.createElement('iframe');
        el.src = 'https://www.youtube-nocookie.com/embed/' + yt[1] + '?autoplay=1&rel=0';
        el.allow = 'autoplay; encrypted-media; picture-in-picture';
        el.allowFullscreen = true;
        el.title = a.textContent.trim();
      } else {
        el = document.createElement('video');
        el.src = src; el.controls = true; el.autoplay = true; el.playsInline = true;
        var cap = a.getAttribute('data-captions');
        if (cap) {
          var t = document.createElement('track');
          t.kind = 'captions'; t.src = cap; t.srclang = 'en'; t.label = 'English'; t.default = true;
          el.appendChild(t);
        }
      }
      box.innerHTML = '';
      box.appendChild(el);
      el.focus && el.focus();
    });
  });
})();
