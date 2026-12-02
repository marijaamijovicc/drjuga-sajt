const track = document.querySelector(".review-slides");
const controls = document.querySelector(".review-controls");
const previous = controls.querySelector('[data-step="-1"]');
const next = controls.querySelector('[data-step="1"]');

function updateReviewControls() {
  const maximum = track.scrollWidth - track.clientWidth;
  controls.hidden = maximum < 2;
  previous.disabled = track.scrollLeft < 2;
  next.disabled = maximum - track.scrollLeft < 2;
}

controls.addEventListener("click", (event) => {
  const button = event.target.closest("button[data-step]");
  if (!button) return;

  const [first, second] = track.children;
  const distance = second.offsetLeft - first.offsetLeft;
  const reducedMotion = matchMedia("(prefers-reduced-motion: reduce)").matches;
  track.scrollBy({
    left: Number(button.dataset.step) * distance,
    behavior: reducedMotion ? "instant" : "smooth",
  });
});

track.addEventListener("scroll", updateReviewControls, { passive: true });
new ResizeObserver(updateReviewControls).observe(track);
updateReviewControls();
