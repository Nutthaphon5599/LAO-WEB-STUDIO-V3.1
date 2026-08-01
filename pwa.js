(() => {
  const installButtonId = 'pwa-install-button';
  let deferredPrompt = null;

  if ('serviceWorker' in navigator) {
    window.addEventListener('load', () => {
      navigator.serviceWorker.register('./service-worker.js').catch((error) => {
        console.warn('Service worker registration failed:', error);
      });
    });
  }

  const getButton = () => document.getElementById(installButtonId);

  window.addEventListener('beforeinstallprompt', (event) => {
    event.preventDefault();
    deferredPrompt = event;
    const button = getButton();
    if (button) button.hidden = false;
  });

  document.addEventListener('click', async (event) => {
    const button = event.target.closest(`#${installButtonId}`);
    if (!button || !deferredPrompt) return;
    deferredPrompt.prompt();
    await deferredPrompt.userChoice;
    deferredPrompt = null;
    button.hidden = true;
  });

  window.addEventListener('appinstalled', () => {
    const button = getButton();
    if (button) button.hidden = true;
    deferredPrompt = null;
  });
})();
