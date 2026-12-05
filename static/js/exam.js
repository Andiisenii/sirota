/* ==========================================================================
   Sirota - provimi i certifikimit: kohëzgjatja, bllokimi i copy/paste,
   dhe regjistrimi i shkeljeve (ndërrim tabi).

   Nuk ka inline script (CSP-safe). Të gjitha të dhënat vijnë nga data-*.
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

  /* ------------------------------------------------------------------ CSRF */
  var csrfMeta = document.querySelector('meta[name="csrf-token"]');
  var csrfToken = csrfMeta ? (csrfMeta.getAttribute("content") || "") : "";

  /* ------------------------------------------------------- raporti i shkeljes */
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
      }).catch(function () { });
    } catch (err) {
      /* injoro */
    }
  }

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
    event.preventDefault();
    report("copy");
  });

  /* ------------------------------------------------ ndërrimi i tabit/dritares */
  document.addEventListener("visibilitychange", function () {
    if (document.visibilityState === "hidden") {
      report("tab");
    }
  });

  window.addEventListener("blur", function () {
    if (document.visibilityState === "visible") {
      report("tab");
    }
  });

  /* ------------------------------------------------- paralajmërim para daljes */
  window.addEventListener("beforeunload", function (event) {
    if (remaining > 0) {
      event.preventDefault();
      event.returnValue = "";
      return "";
    }
    return undefined;
  });
})();
