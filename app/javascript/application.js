// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails

document.addEventListener("DOMContentLoaded", function() {
  if (window.dragula) {
    dragula([document.getElementById('patch')])
  }
});