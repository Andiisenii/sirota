/* ==========================================================================
   Sirota — rivendosja e fjalekalimit.

   Supabase e dergon email-in e rikuperimit me link qe permban tokenin ne
   FRAGMENTIN e URL-se (#access_token=...&type=recovery). Fragmenti nuk
   dergohet ne server, prandaj JS-ja e lexon dhe e kalon te forma.

   CSP-safe: asnje skript inline.
   ========================================================================== */
(function () {
  "use strict";

  var form = document.getElementById("reset-form");
  if (!form) { return; }

  var field = document.getElementById("supabase_token");
  var notice = document.getElementById("reset-invalid");
  var serverToken = form.getAttribute("data-server-token") || "";

  function showForm() {
    form.hidden = false;
    if (notice) { notice.hidden = true; }
  }

  function showInvalid() {
    form.hidden = true;
    if (notice) { notice.hidden = false; }
  }

  var hash = window.location.hash || "";
  var token = "";
  if (hash.length > 1) {
    var params = new URLSearchParams(hash.replace(/^#/, ""));
    token = params.get("access_token") || "";
  }

  if (token) {
    if (field) { field.value = token; }
    showForm();
    // Pastro fragmentin nga URL (tokeni mbetet vetem ne DOM)
    if (window.history && window.history.replaceState) {
      window.history.replaceState(null, "", window.location.pathname + window.location.search);
    }
    return;
  }

  if (serverToken) {
    showForm();
    return;
  }

  showInvalid();
})();
