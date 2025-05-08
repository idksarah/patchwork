// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails

document.addEventListener("DOMContentLoaded", function() {
  if (containers.length > 0 && window.dragula) {
    window.dragula(document.querySelector('.patch'));
  }
});