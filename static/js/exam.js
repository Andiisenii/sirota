/* ==========================================================================
   Sirota - provimi i certifikimit: kohëzgjatja, bllokimi i copy/paste,
   dhe regjistrimi i shkeljeve (ndërrim tabi).

   Nuk ka inline script (CSP-safe). Të gjitha të dhënat vijnë nga data-*.

   Mësim (2026-12-06): shkeljet e gabuera e prishnin provin pa arsye.
     - `visibilitychange` -> "hidden" ndodh edhe kur faqja po shkarkohet
       (klik "Next" = navigim), prandaj nuk raportohet më vetëm.
     - Kontrolli bëhet me vonesë 250ms: nëse faqja po shkarkohet, timer-i
       nuk ekzekutohet kurrë → nuk ka shkelje të rreme.
     - `window.blur` NUK raportohet më (i binte edhe kur humbte fokusi
       pa ndërrim tabi).
     - Nuk ka më dialog "are you sure you want to leave" te butoni Next:
       përgjigjet ruhen te serveri pas çdo Next, pra s'ka çfarë të humbasë.
   ========================================================================== */
(function () {
  "use strict";

  var shell = document.querySelector(".exam-shell");
  if (!shell) { return; }

  var timerEl = document.getElementById("exam-timer");
  var form = document.getElementById("exam-form");
  var url = shell.getAttribute("data-exam-url");
  var index = shell.getAttribute("data-index") || "1";
  var remaining = parseInt(shell.getAttribute("data-remaining") || "0", 10);
  var reported = {};
  var leaving = false;

  /* ------------------------------------------------------------------ CSRF */
  var csrfMeta = document.querySelector('meta[name="csrf-token"]');
  var csrfToken = csrfMeta ? (csrfMeta.getAttribute("content") || "") : "";

  /* ------------------------------------------------------- raporti i shkeljes */
  function showWarning(count, limit) {
    var box = document.getElementById("exam-violation-warning");
    if (!box) { return; }
    var message = box.getAttribute("data-message") || "";
    if (typeof count === "number" && typeof limit === "number") {
      message = message + " (" + count + "/" + limit + ")";
    }
    box.textContent = message;
    box.hidden = false;
  }

  function report(kind) {
    if (!url) { return; }
    var key = kind + ":" + index;
    if (reported[key]) { return; }
    reported[key] = true;
    try {
      var body = new FormData();
      body.append("kind", kind);
      body.append("index", index);
      fetch(url, {
        method: "POST",
        body: body,
        credentials: "same-origin",
        headers: {
          "X-Requested-With": "fetch",
          "X-CSRF-Token": csrfToken
        }
      })
        .then(function (response) { return response.json(); })
        .then(function (data) {
          if (data && (data.violations || 0) > 0) {
            showWarning(data.violations, data.limit);
          }
        })
        .catch(function () { });
    } catch (err) {
      /* injoro */
    }
  }

  /* ------------------------------------------- dalja nga faqja (pa shkelje) */
  if (form) {
    form.addEventListener("submit", function () { leaving = true; });
  }
  window.addEventListener("pagehide", function () { leaving = true; });

  /* ------------------------------------------------------------- kohëzgjatja */
  function two(value) {
    return value < 10 ? "0" + value : String(value);
  }

  function tick() {
    if (remaining <= 0) { return; }
    remaining -= 1;
    var minutes = Math.floor(remaining / 60);
    var seconds = remaining % 60;
    if (timerEl) {
      timerEl.textContent = two(minutes) + ":" + two(seconds);
      timerEl.classList.toggle("is-urgent", remaining <= 300);
    }
    if (remaining <= 0) {
      if (timerEl) { timerEl.textContent = "00:00"; }
      if (form) { form.submit(); }
    }
  }

  if (timerEl) {
    var minutes = Math.floor(remaining / 60);
    var seconds = remaining % 60;
    timerEl.textContent = two(minutes) + ":" + two(seconds);
    window.setInterval(tick, 1000);
  }

  /* ------------------------------------------------- bllokimi i copy/paste */
  function block(event) {
    event.preventDefault();
    report("copy");
    if (typeof window.alert === "function") {
      window.alert(shell.getAttribute("data-copy-blocked") || "");
    }
  }

  document.addEventListener("copy", block, true);
  document.addEventListener("cut", block, true);
  document.addEventListener("paste", block, true);
  document.addEventListener("contextmenu", function (event) {
    // Bllokon menunë (që të mos ketë paste), por NUK regjistron shkelje:
    // klik i djathtas është i zakonshëm dhe nuk është mashtrim.
    event.preventDefault();
  });

  /* ------------------------------------------------ ndërrimi i tabit/dritares
     Raportohet VETËM nëse faqja mbetet e fshehur pas 250ms — pra ndërrim
     tabi i vërtetë, jo shkarkim faqeje. */
  function checkHidden() {
    window.setTimeout(function () {
      if (leaving) { return; }
      if (document.visibilityState === "hidden") { report("tab"); }
    }, 250);
  }

  document.addEventListener("visibilitychange", function () {
    if (document.visibilityState === "hidden") { checkHidden(); }
  });
})();
