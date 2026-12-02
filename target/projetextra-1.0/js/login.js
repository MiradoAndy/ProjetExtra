// Afficher / masquer le mot de passe (bouton œil)
document.querySelectorAll(".toggle-pwd").forEach(function (btn) {
  btn.addEventListener("click", function () {
    var input = btn.parentElement.querySelector("input");
    var show = input.type === "password";
    input.type = show ? "text" : "password";
    btn.querySelector(".slash").style.display = show ? "" : "none"; // œil barré quand le mot de passe est visible
    btn.setAttribute("aria-label", show ? "Masquer le mot de passe" : "Afficher le mot de passe");
  });
});

// Garde-fou des transitions entre pages : si on clique (lien ou formulaire) alors que
// l'animation d'arrivée de la page est encore en cours (~0,7 s), le navigateur annule
// la transition suivante. On retarde donc le clic jusqu'à la fin de l'animation.
(function () {
  var GARDE = 900; // ms écoulées depuis le début de la navigation vers cette page

  function attente() { return Math.max(0, GARDE - performance.now()); }

  document.addEventListener("click", function (e) {
    var a = e.target.closest && e.target.closest("a[href]");
    if (!a || a.target || e.defaultPrevented || e.button !== 0 ||
        e.ctrlKey || e.metaKey || e.shiftKey || a.origin !== location.origin) return;
    var w = attente();
    if (w <= 0) return;
    e.preventDefault();
    setTimeout(function () { location.href = a.href; }, w);
  });

  document.addEventListener("submit", function (e) {
    var w = attente();
    if (w <= 0 || e.defaultPrevented) return;
    var f = e.target;
    e.preventDefault();
    setTimeout(function () { f.submit(); }, w);
  });
})();
