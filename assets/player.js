// Runs the Unity build in ./Build of whichever game page loaded this script.
const canvas = document.getElementById('game');
const loading = document.getElementById('loading');
const status = document.getElementById('status');
const progress = document.getElementById('progress');
const fullscreen = document.getElementById('fullscreen');

function fail(error) {
  console.error(error);
  progress.hidden = true;
  status.textContent = 'The game could not load. Refresh to try again, or try a different browser.';
}

const config = {
  dataUrl: 'Build/WebGL.data',
  frameworkUrl: 'Build/WebGL.framework.js',
  codeUrl: 'Build/WebGL.wasm',
  streamingAssetsUrl: 'StreamingAssets',
  companyName: 'Matt Warneke',
  productName: document.title,
};
if (canvas.dataset.pixelRatio) config.devicePixelRatio = Number(canvas.dataset.pixelRatio);

const loader = document.createElement('script');
loader.src = 'Build/WebGL.loader.js';
loader.onerror = () => fail(new Error('Could not load ' + loader.src));
loader.onload = () => {
  createUnityInstance(canvas, config, (value) => { progress.value = value; })
    .then((game) => {
      loading.hidden = true;
      fullscreen.disabled = false;
      fullscreen.onclick = () => game.SetFullscreen(1);
    })
    .catch(fail);
};
document.body.append(loader);
