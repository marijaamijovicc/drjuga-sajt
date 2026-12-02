const menuBar = document.querySelector(".menu-bar");

function updateMenuHeight() {
  document.documentElement.style.setProperty("--menu-height", `${menuBar.offsetHeight}px`);
}

updateMenuHeight();
new ResizeObserver(updateMenuHeight).observe(menuBar);

function updateMenuBackground() {
  menuBar.toggleAttribute("data-scrolled", window.scrollY > 0);
}

updateMenuBackground();
window.addEventListener("scroll", updateMenuBackground, { passive: true });

const toggle = menuBar.querySelector(".menu-toggle");
const mobile = matchMedia("(max-width: 720px)");

function setMenuOpen(open) {
  toggle.setAttribute("aria-expanded", String(open));
  toggle.setAttribute("aria-label", open ? "Zatvori meni" : "Otvori meni");
}

toggle.hidden = false;
menuBar.classList.add("has-toggle");
toggle.addEventListener("click", () => setMenuOpen(toggle.getAttribute("aria-expanded") === "false"));
mobile.addEventListener("change", () => setMenuOpen(false));
document.addEventListener("keydown", (event) => {
  if (event.key === "Escape" && toggle.getAttribute("aria-expanded") === "true") {
    setMenuOpen(false);
    toggle.focus();
  }
});
document.addEventListener("click", (event) => {
  if (!menuBar.contains(event.target) && toggle.getAttribute("aria-expanded") === "true") {
    setMenuOpen(false);
  }
});
