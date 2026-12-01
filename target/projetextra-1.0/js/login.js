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
