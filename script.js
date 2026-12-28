const root = document.documentElement;
const button = document.getElementById("theme-toggle");
const systemDark = window.matchMedia("(prefers-color-scheme: dark)");

const currentTheme = () => root.dataset.theme || (systemDark.matches ? "dark" : "light");

function updateLabel() {
  button.textContent = currentTheme() === "dark" ? "Light theme" : "Dark theme";
}

button.addEventListener("click", () => {
  const next = currentTheme() === "dark" ? "light" : "dark";
  root.dataset.theme = next;
  try {
    localStorage.setItem("theme", next);
  } catch {
    // Storage can be blocked; the theme still changes for this visit.
  }
  updateLabel();
});

systemDark.addEventListener("change", updateLabel);
updateLabel();
button.hidden = false;
