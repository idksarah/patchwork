// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
//= require dragula

// Example: Make all elements with class 'draggable-container' draggable

document.addEventListener("DOMContentLoaded", () => {
    console.log("shdfks")
  const containers = document.querySelectorAll("#patch_1");
  if (containers.length > 0) {
    dragula(Array.from(containers));
  }
});