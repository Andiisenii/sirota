/* Sirota — tema: system / light / dark.
   Ngarkohet në <head> që tema të zbatohet para vizatimit (pa flash). */
(function () {
  "use strict";
  var KEY = "sirota-theme";
  var MODES = ["system", "light", "dark"];
  /* shenjë që tregon se JS është aktiv → animacione progressive-enhancement */
  document.documentElement.classList.add("js");
  try {
    var stored = window.localStorage.getItem(KEY);
    if (MODES.indexOf(stored) > -1) {
      document.documentElement.setAttribute("data-theme", stored);
    }
  } catch (error) {
    /* localStorage i bllokuar → vazhdo me sistemin */
  }
})();
