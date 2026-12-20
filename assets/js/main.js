// Evrim Yaşar | Hayatımız Tiyatro — site davranışları
(function () {
  "use strict";

  // Yerel görsel henüz indirilmemişse, kaynak sitedeki adresi kullan.
  document.querySelectorAll("img[data-fallback]").forEach(function (img) {
    function useFallback() {
      var fb = img.getAttribute("data-fallback");
      if (fb && img.src !== fb) {
        img.removeAttribute("data-fallback");
        img.src = fb;
      } else {
        img.classList.add("is-missing");
      }
    }
    if (img.complete && img.naturalWidth === 0) useFallback();
    else img.addEventListener("error", useFallback);
  });

  // Mobil menü
  var nav = document.querySelector(".nav");
  var toggle = document.querySelector(".nav__toggle");
  toggle.addEventListener("click", function () {
    var open = nav.classList.toggle("is-open");
    toggle.setAttribute("aria-expanded", open ? "true" : "false");
    toggle.setAttribute("aria-label", open ? "Menüyü kapat" : "Menüyü aç");
  });
  document.querySelectorAll(".nav__menu a").forEach(function (a) {
    a.addEventListener("click", function () {
      nav.classList.remove("is-open");
      toggle.setAttribute("aria-expanded", "false");
    });
  });

  // Aktif menü bağlantısı
  var links = Array.prototype.slice.call(document.querySelectorAll('.nav__menu a[href^="#"]'));
  var sections = links
    .map(function (a) { return document.querySelector(a.getAttribute("href")); })
    .filter(Boolean);

  // Kaydırınca beliren öğeler + sayaçlar + aktif bölüm
  if ("IntersectionObserver" in window) {
    var revealObs = new IntersectionObserver(function (entries) {
      entries.forEach(function (e) {
        if (e.isIntersecting) {
          e.target.classList.add("is-in");
          revealObs.unobserve(e.target);
        }
      });
    }, { threshold: 0.12 });
    document.querySelectorAll(".reveal").forEach(function (el) { revealObs.observe(el); });

    var countObs = new IntersectionObserver(function (entries) {
      entries.forEach(function (e) {
        if (!e.isIntersecting) return;
        countUp(e.target);
        countObs.unobserve(e.target);
      });
    }, { threshold: 0.6 });
    document.querySelectorAll("[data-count]").forEach(function (el) { countObs.observe(el); });

    var secObs = new IntersectionObserver(function (entries) {
      entries.forEach(function (e) {
        if (!e.isIntersecting) return;
        links.forEach(function (a) {
          a.classList.toggle("is-current", a.getAttribute("href") === "#" + e.target.id);
        });
      });
    }, { rootMargin: "-45% 0px -50% 0px" });
    sections.forEach(function (s) { secObs.observe(s); });
  } else {
    document.documentElement.classList.remove("js");
  }

  function countUp(el) {
    var target = parseInt(el.getAttribute("data-count"), 10);
    var start = performance.now();
    var dur = 1400;
    function tick(now) {
      var p = Math.min((now - start) / dur, 1);
      var eased = 1 - Math.pow(1 - p, 3);
      el.textContent = Math.round(target * eased).toLocaleString("tr-TR");
      if (p < 1) requestAnimationFrame(tick);
    }
    requestAnimationFrame(tick);
  }

  // Oyun filtreleri
  var chips = document.querySelectorAll(".chip[data-filter]");
  chips.forEach(function (chip) {
    chip.addEventListener("click", function () {
      var f = chip.getAttribute("data-filter");
      chips.forEach(function (c) { c.classList.toggle("is-active", c === chip); });
      document.querySelectorAll(".play").forEach(function (card) {
        var cats = (card.getAttribute("data-cat") || "").split(" ");
        card.classList.toggle("is-hidden", f !== "hepsi" && cats.indexOf(f) === -1);
      });
    });
  });

  // Yıl
  var y = document.getElementById("yil");
  if (y) y.textContent = new Date().getFullYear();
})();
