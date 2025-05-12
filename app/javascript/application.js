// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails

document.addEventListener("DOMContentLoaded", function() {
  if (window.dragula) {
    dragula([document.getElementById('patch')])
  }
});

const audio = new Audio('https://hc-cdn.hel1.your-objectstorage.com/s/v3/bac0853d02aa18dd8fe880c198454588f9711c6a_506053__mellau__button-click-2-_audiotrimmer.com__audio.mp4');
document.addEventListener('click', (event)=>{
  let el = event.target.closest('a.btn');
  if (el) {
    event.preventDefault();
    audio.play();
    audio.onended = function() { window.location = el.href };
  }
});