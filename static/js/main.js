/* ==========================================================================
   CompliFlowNMK — sjellja e faqes (pa inline script: CSP-safe).
   ========================================================================== */
(function () {
  "use strict";

  var reduceMotion = window.matchMedia
    ? window.matchMedia("(prefers-reduced-motion: reduce)").matches
    : false;

  /* ---------------------------------------------------------- menu mobile */
  function initNav() {
    var toggle = document.querySelector(".nav-toggle");
    var nav = document.getElementById("primary-nav");
    if (!toggle || !nav) { return; }

    var links = Array.prototype.slice.call(nav.querySelectorAll("a"));
    links.forEach(function (link, index) {
      link.style.setProperty("--i", String(index));
    });

    function openNav() {
      nav.classList.add("is-open");
      toggle.setAttribute("aria-expanded", "true");
      document.body.style.overflow = "hidden";
      var first = links[0];
      if (first) { first.focus(); }
    }

    function closeNav() {
      nav.classList.remove("is-open");
      toggle.setAttribute("aria-expanded", "false");
      document.body.style.overflow = "";
      toggle.focus();
    }

    toggle.addEventListener("click", function () {
      if (toggle.getAttribute("aria-expanded") === "true") { closeNav(); } else { openNav(); }
    });

    nav.addEventListener("click", function (event) {
      if (event.target.tagName === "A" && nav.classList.contains("is-open")) { closeNav(); }
    });

    document.addEventListener("keydown", function (event) {
      if (!nav.classList.contains("is-open")) { return; }
      if (event.key === "Escape") { closeNav(); return; }
      if (event.key !== "Tab") { return; }
      // focus trap
      var focusables = [toggle].concat(links);
      var index = focusables.indexOf(document.activeElement);
      if (event.shiftKey && index <= 0) {
        event.preventDefault();
        focusables[focusables.length - 1].focus();
      } else if (!event.shiftKey && index === focusables.length - 1) {
        event.preventDefault();
        focusables[0].focus();
      }
    });

    window.addEventListener("resize", function () {
      if (window.innerWidth > 900 && nav.classList.contains("is-open")) { closeNav(); }
    });
  }

  /* ------------------------------------------- shiriti i progresit + header compact */
  function initHeader() {
    var header = document.querySelector(".site-header");
    var bar = document.querySelector(".scroll-progress span");
    if (!header && !bar) { return; }
    var ticking = false;
    function update() {
      if (header) {
        header.classList.toggle("is-compact", window.scrollY > 32);
      }
      if (bar) {
        var total = document.documentElement.scrollHeight - window.innerHeight;
        var ratio = total > 0 ? Math.min(Math.max(window.scrollY / total, 0), 1) : 0;
        bar.style.width = (ratio * 100).toFixed(2) + "%";
      }
      ticking = false;
    }
    window.addEventListener("scroll", function () {
      if (!ticking) {
        ticking = true;
        window.requestAnimationFrame(update);
      }
    }, { passive: true });
    window.addEventListener("resize", update, { passive: true });
    update();
  }

  /* ------------------------------------- animacione automatike ne çdo faqe */
  var REVEAL_SELECTORS = [
    ".page-head", ".section-title", ".panel", ".card", ".feature", ".callout",
    ".hero-copy", ".hero-panel", ".timeline-step", ".faq-item", ".kv",
    ".status-card", ".two-col > *", ".grid-2 > *", ".grid-3 > *", ".grid-4 > *",
    ".legal-body > h2", ".legal-body > h3", ".legal-body > p", ".legal-body > ul",
    ".legal-body > ol", ".legal-body > .table-wrap", ".legal-body > .callout",
    ".legal > h2", ".legal > h3", ".legal > p", ".legal > ul", ".legal > ol",
    ".legal > .table-wrap", ".legal > .callout", ".legal-intro",
    ".site-footer .footer-col", ".site-footer .footer-brand"
  ];

  function initAutoReveal() {
    if (reduceMotion || !window.IntersectionObserver) { return; }
    var picked = [];
    REVEAL_SELECTORS.forEach(function (selector) {
      var nodes = document.querySelectorAll("main " + selector + ", .site-footer " + selector);
      Array.prototype.forEach.call(nodes, function (node) {
        if (node.classList.contains("reveal")) { return; }
        /* fushet e fshehura (CSRF etj.) nuk kanë përmasa — nuk animohen */
        if (node.tagName === "INPUT" && node.type === "hidden") { return; }
        if (node.parentNode && node.parentNode.closest && node.parentNode.closest(".reveal")) { return; }
        if (picked.indexOf(node) === -1) { picked.push(node); }
      });
    });    picked.forEach(function (node, index) {
      node.classList.add("reveal");
      node.setAttribute("data-delay", String(Math.min(index * 55, 330)));
    });
  }

  /* ---------------------------------------------------------- reveal */
  function initReveal() {
    var items = Array.prototype.slice.call(document.querySelectorAll(".reveal"));
    if (!items.length) { return; }
    if (reduceMotion || !window.IntersectionObserver) {
      items.forEach(function (item) { item.classList.add("is-visible"); });
      return;
    }
    /* sigurie: nëse diçka nuk ndodh, përmbajtja duhet të shihet gjithsesi */
    window.setTimeout(function () {
      items.forEach(function (item) {
        if (!item.classList.contains("is-visible")) { item.classList.add("is-visible"); }
      });
    }, 2500);
    var observer = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (!entry.isIntersecting) { return; }
        var delay = parseInt(entry.target.getAttribute("data-delay") || "0", 10);
        window.setTimeout(function () { entry.target.classList.add("is-visible"); }, delay);
        observer.unobserve(entry.target);
      });
    }, { threshold: 0.12, rootMargin: "0px 0px -40px 0px" });

    items.forEach(function (item) {
      var delay = parseInt(item.getAttribute("data-delay") || "0", 10);
      if (delay) { item.style.transitionDelay = delay + "ms"; }
      observer.observe(item);
    });
  }

  /* ---------------------------------------------------------- akordeon FAQ */
  function initAccordions() {
    var triggers = Array.prototype.slice.call(document.querySelectorAll(".accordion-trigger"));
    triggers.forEach(function (trigger) {
      var panel = document.getElementById(trigger.getAttribute("aria-controls"));
      if (!panel) { return; }
      trigger.addEventListener("click", function () {
        var expanded = trigger.getAttribute("aria-expanded") === "true";
        if (expanded) {
          panel.style.height = panel.scrollHeight + "px";
          window.requestAnimationFrame(function () {
            panel.style.height = "0px";
            trigger.setAttribute("aria-expanded", "false");
          });
        } else {
          trigger.setAttribute("aria-expanded", "true");
          panel.style.height = panel.scrollHeight + "px";
          window.setTimeout(function () {
            if (trigger.getAttribute("aria-expanded") === "true") { panel.style.height = "auto"; }
          }, 280);
        }
      });
    });
    // Gjendja fillestare: mbyllur
    triggers.forEach(function (trigger) {
      var panel = document.getElementById(trigger.getAttribute("aria-controls"));
      if (panel) { panel.style.height = "0px"; }
    });
  }

  /* ---------------------------------------------------------- ToC scrollspy */
  function initToc() {
    var toc = document.querySelector(".toc");
    if (!toc || !window.IntersectionObserver) { return; }
    var links = Array.prototype.slice.call(toc.querySelectorAll("a[href^='#']"));
    if (!links.length) { return; }
    var map = {};
    links.forEach(function (link) {
      var id = link.getAttribute("href").slice(1);
      var target = document.getElementById(id);
      if (target) { map[id] = link; }
    });
    var observer = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        var link = map[entry.target.id];
        if (!link) { return; }
        if (entry.isIntersecting) {
          links.forEach(function (item) { item.classList.remove("is-active"); });
          link.classList.add("is-active");
        }
      });
    }, { rootMargin: "-30% 0px -60% 0px", threshold: 0 });
    Object.keys(map).forEach(function (id) {
      observer.observe(document.getElementById(id));
    });
  }

  /* ---------------------------------------------------------- hash + smooth */
  /* ------------------------------------------- 'video' i historisë së leksionit
     Ilustrimi i animuar + 4 panele të historisë që ndërrohen si në video. */
  function initLessonStory() {
    var box = document.getElementById("lesson-story");
    if (!box) { return; }
    var list = document.getElementById("story-list");
    var bar = document.getElementById("story-bar");
    var toggle = document.getElementById("story-toggle");
    if (!list) { return; }
    var items = list.querySelectorAll("li[data-step]");
    if (!items.length) { return; }
    var index = 0;
    var playing = box.getAttribute("data-autoplay") === "1";
    var timer = null;
    var STEP_MS = 7000;

    function show(next) {
      index = (next + items.length) % items.length;
      for (var i = 0; i < items.length; i += 1) {
        items[i].classList.toggle("is-active", i === index);
      }
      if (bar) { bar.style.width = (((index + 1) / items.length) * 100) + "%"; }
    }

    function schedule() {
      if (timer) { window.clearInterval(timer); timer = null; }
      if (playing) { timer = window.setInterval(function () { show(index + 1); }, STEP_MS); }
    }

    if (toggle) {
      toggle.addEventListener("click", function () {
        playing = !playing;
        toggle.textContent = playing
          ? (toggle.getAttribute("data-pause") || "Pause")
          : (toggle.getAttribute("data-play") || "Play");
        schedule();
      });
    }

    list.addEventListener("click", function (event) {
      var item = event.target.closest ? event.target.closest("li[data-step]") : null;
      if (!item) { return; }
      show(parseInt(item.getAttribute("data-step"), 10) - 1);
      schedule();
    });

    show(0);
    schedule();
  }

  function initAnchors() {
    document.addEventListener("click", function (event) {
      var link = event.target.closest ? event.target.closest('a[href^="#"]') : null;
      if (!link) { return; }
      var id = link.getAttribute("href").slice(1);
      if (!id) { return; }
      var target = document.getElementById(id);
      if (!target) { return; }
      event.preventDefault();
      var offset = 96;
      var top = target.getBoundingClientRect().top + window.scrollY - offset;
      window.scrollTo({ top: top, behavior: reduceMotion ? "auto" : "smooth" });
      history.replaceState(null, "", "#" + id);
    });
  }

  /* ---------------------------------------------------------- kopjim i tekstit */
  function initCopy() {
    var buttons = Array.prototype.slice.call(document.querySelectorAll("[data-copy-target]"));
    if (!buttons.length) { return; }
    buttons.forEach(function (button) {
      button.addEventListener("click", function () {
        var target = document.getElementById(button.getAttribute("data-copy-target"));
        if (!target) { return; }
        var text = (target.innerText || target.textContent || "").trim();
        var done = function () {
          var original = button.textContent;
          button.textContent = button.getAttribute("data-copied-label") || "✓";
          window.setTimeout(function () { button.textContent = original; }, 1600);
        };
        if (navigator.clipboard && navigator.clipboard.writeText) {
          navigator.clipboard.writeText(text).then(done, function () {});
          return;
        }
        var area = document.createElement("textarea");
        area.value = text;
        area.setAttribute("readonly", "readonly");
        area.style.position = "absolute";
        area.style.left = "-9999px";
        document.body.appendChild(area);
        area.select();
        try { document.execCommand("copy"); done(); } catch (error) { /* injor */ }
        document.body.removeChild(area);
      });
    });
  }

  /* ---------------------------------------------------------- tema (system/light/dark) */
  var THEME_KEY = "sirota-theme";
  var THEME_MODES = ["system", "light", "dark"];
  var THEME_LABELS = {
    system: { sq: "Sistem", en: "System", mk: "Систем" },
    light: { sq: "E çelët", en: "Light", mk: "Светла" },
    dark: { sq: "E errët", en: "Dark", mk: "Темна" },
  };

  function currentTheme() {
    var value = document.documentElement.getAttribute("data-theme");
    return THEME_MODES.indexOf(value) > -1 ? value : "system";
  }

  function applyTheme(mode) {
    if (THEME_MODES.indexOf(mode) === -1) { mode = "system"; }
    document.documentElement.setAttribute("data-theme", mode);
    try { window.localStorage.setItem(THEME_KEY, mode); } catch (error) { /* injor */ }
    var lang = document.documentElement.getAttribute("lang") || "sq";
    if (!THEME_LABELS.system[lang]) { lang = "sq"; }
    var options = document.querySelectorAll("[data-theme-set]");
    Array.prototype.forEach.call(options, function (option) {
      var active = option.getAttribute("data-theme-set") === mode;
      option.setAttribute("aria-pressed", active ? "true" : "false");
    });
    var buttons = document.querySelectorAll("[data-theme-toggle]");
    Array.prototype.forEach.call(buttons, function (button) {
      button.setAttribute("data-theme-mode", mode);
      var label = button.querySelector(".theme-label");
      if (label) { label.textContent = THEME_LABELS[mode][lang]; }
      button.setAttribute("aria-label", THEME_LABELS[mode][lang] + " — " + THEME_LABELS.system[lang]);
    });
  }

  function initTheme() {
    applyTheme(currentTheme());
    var options = document.querySelectorAll("[data-theme-set]");
    Array.prototype.forEach.call(options, function (option) {
      option.addEventListener("click", function () {
        applyTheme(option.getAttribute("data-theme-set"));
      });
    });
    var buttons = document.querySelectorAll("[data-theme-toggle]");
    Array.prototype.forEach.call(buttons, function (button) {
      button.addEventListener("click", function () {
        var next = THEME_MODES[(THEME_MODES.indexOf(currentTheme()) + 1) % THEME_MODES.length];
        applyTheme(next);
      });
    });
  }

  /* ------------------------------------------- shiritat e progresit (pa style inline) */
  function initProgress() {
    var bars = Array.prototype.slice.call(document.querySelectorAll(".progress > span[data-percent]"));
    bars.forEach(function (bar) {
      var percent = parseFloat(bar.getAttribute("data-percent") || "0");
      bar.style.width = Math.max(0, Math.min(100, percent)) + "%";
    });
  }

  /* --------------------------------------------------- PWA: service worker */
  function initServiceWorker() {
    if (!("serviceWorker" in navigator)) { return; }
    var loggedIn = (document.body && document.body.getAttribute("data-logged-in")) === "1";
    try {
      navigator.serviceWorker.register("/sw.js", { scope: "/" }).then(function () {
        /* Pas logout-it: pastro faqet e ruajtura (p.sh. emri i përdoruesit). */
        if (!loggedIn && navigator.serviceWorker.controller) {
          navigator.serviceWorker.controller.postMessage({ type: "clear-pages" });
        }
      }).catch(function () { });
    } catch (err) {
      /* injoro */
    }
  }

  /* --------------------------------------------- shiriti "offline" (PWA) */
  function initOfflineBanner() {
    var banner = document.getElementById("offline-banner");
    if (!banner) { return; }
    function sync() {
      if (navigator.onLine === false) {
        banner.hidden = false;
      } else {
        banner.hidden = true;
      }
    }
    window.addEventListener("online", sync);
    window.addEventListener("offline", sync);
    sync();
  }

  function boot() {
    initNav();
    initHeader();
    initAutoReveal();
    initReveal();
    initAccordions();
    initToc();
    initAnchors();
    initLessonStory();
    initCopy();
    initTheme();
    initProgress();
    initOfflineBanner();
    initServiceWorker();
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", boot);
  } else {
    boot();
  }
})();
/* ------------------------------------------- rikuperimi i fjalekalimit (Supabase)
   Supabase e kthen linkun ose gabimin: tokeni vjen ne FRAGMENT (#access_token=...),
   gabimi (link i skaduar/përdorur) vjen ne query ose fragment
   (?error=access_denied&error_code=otp_expired). Te dyja rastet shkojnë te
   /reset-password, që klienti të mos mbetetë në faqen kryesore pa udhëzim. */
(function () {
  "use strict";
  var path = window.location.pathname || "";
  if (path.indexOf("/reset-password") !== -1) { return; }

  var hash = window.location.hash || "";
  var hashParams = new URLSearchParams(hash.replace(/^#/, ""));
  var queryParams = new URLSearchParams((window.location.search || "").replace(/^\?/, ""));

  // 1) linku i rikuperimit (tokeni) -> /reset-password#access_token=...
  if (hashParams.get("access_token")) {
    window.location.replace("/reset-password" + hash);
    return;
  }

  // 2) Supabase ktheu gabim -> /reset-password?expired=1 (mesazh i qartë + buton)
  var code = hashParams.get("error_code") || hashParams.get("error") || "";
  if (!code) {
    code = queryParams.get("error_code") || queryParams.get("error") || "";
  }
  if (code.indexOf("otp_expired") !== -1 || code.indexOf("access_denied") !== -1) {
    window.location.replace("/reset-password?expired=1");
  }
})();

