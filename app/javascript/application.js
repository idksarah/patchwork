// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails

document.addEventListener("DOMContentLoaded", function() {
  if (window.dragula) {
    dragula([document.getElementById('patch')])
  }
  
  const audio = new Audio('https://hc-cdn.hel1.your-objectstorage.com/s/v3/bac0853d02aa18dd8fe880c198454588f9711c6a_506053__mellau__button-click-2-_audiotrimmer.com__audio.mp4');
  const toggle_sfx = document.getElementById('toggle-sfx');

  let sfx_on = true;

  document.addEventListener('click', (event) => {
    if(event.target.id === 'toggle-sfx') {
      sfx_on = !sfx_on;
      toggle_sfx.src = sfx_on ? console.log('what') : console.log('meow');
      toggle_sfx.src = sfx_on ? 'https://hc-cdn.hel1.your-objectstorage.com/s/v3/082f52def4e4f6033f7f6fc48102b0cdd1ce802e_img_2791.jpg' :  'https://hc-cdn.hel1.your-objectstorage.com/s/v3/a36cc4452e31e191a92a1101f0d7d0ae98495a5d_img_2792.jpg';
      return;
    }

    let el = event.target.closest('a.btn');
    if (el && sfx_on) {
      event.preventDefault();
      audio.play();
      audio.onended = function() { window.location = el.href };
    }
  })
});
