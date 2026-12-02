(() => {
  const root = document.documentElement;
  const storageKey = "dr-juga-theme";
  const isLocalFile = location.protocol === "file:";
  const url = new URL(location.href);
  let savedTheme;
  try {
    savedTheme = localStorage.getItem(storageKey);
  } catch {
    // A file URL or browser privacy setting can disable storage.
  }
  const initialTheme = (isLocalFile && url.searchParams.get("tema")) || savedTheme;
  root.dataset.theme = initialTheme === "light" ? "light" : "dark";

  document.addEventListener("DOMContentLoaded", () => {
    const button = document.querySelector(".theme-toggle");
    const updateLabel = () => {
      button.setAttribute("aria-label", root.dataset.theme === "light" ? "Uključi tamnu temu" : "Uključi svetlu temu");
    };
    function updateLocalLinks() {
      if (!isLocalFile) return;
      for (const link of document.querySelectorAll('a[href]')) {
        const href = link.getAttribute("href");
        if (!/^[\w-]+\.html(?:[?#]|$)/.test(href)) continue;
        const target = new URL(href, location.href);
        target.searchParams.set("tema", root.dataset.theme);
        link.setAttribute("href", target.pathname.split("/").pop() + target.search + target.hash);
      }
    }
    updateLabel();
    updateLocalLinks();
    button.hidden = false;
    button.addEventListener("click", () => {
      const theme = root.dataset.theme === "light" ? "dark" : "light";
      root.dataset.theme = theme;
      try {
        localStorage.setItem(storageKey, theme);
      } catch {
        // Local navigation still carries the theme in the URL.
      }
      if (isLocalFile) {
        url.searchParams.set("tema", theme);
        try { history.replaceState(null, "", url); } catch { /* File URL history can be restricted. */ }
      }
      updateLocalLinks();
      updateLabel();
    });
  });
})();
