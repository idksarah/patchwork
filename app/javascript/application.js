// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
document.addEventListener("DOMContentLoaded", function() {
  if (window.dragula) {
    dragula([document.getElementById("patch")])
  }
  const audio = new Audio('https://hc-cdn.hel1.your-objectstorage.com/s/v3/bac0853d02aa18dd8fe880c198454588f9711c6a_506053__mellau__button-click-2-_audiotrimmer.com__audio.mp4');
  const toggle_sfx = document.getElementById('toggle-sfx');

  let sfx_on = localStorage.getItem('sfx_on') === 'false' ? false : true;
  
  if (toggle_sfx) {
    toggle_sfx.src = sfx_on
      ? 'https://hc-cdn.hel1.your-objectstorage.com/s/v3/b8e6fd8e0afbc119130c075af838c72958728df6_image.png'
      : 'https://hc-cdn.hel1.your-objectstorage.com/s/v3/7b74427bd13b7e4d9662585c20a355208c632627_image.png';
  }

  document.addEventListener('click', (event) => {
    if(event.target.id === 'toggle-sfx') {
      sfx_on = !sfx_on;
      localStorage.setItem("sfx_on", sfx_on.toString())
      toggle_sfx.src = sfx_on ? 'https://hc-cdn.hel1.your-objectstorage.com/s/v3/b8e6fd8e0afbc119130c075af838c72958728df6_image.png' :  'https://hc-cdn.hel1.your-objectstorage.com/s/v3/7b74427bd13b7e4d9662585c20a355208c632627_image.png';
      return;
    }

    let el = event.target.closest('a.btn');
    if (el && sfx_on) {
      console.log(sfx_on);
      event.preventDefault();
      audio.play();
      audio.onended = function() {  };
      window.location = el.href
    }
  })
});
