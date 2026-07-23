function hideLoadingSplash() {
  const splash = document.getElementById('loading-splash');
  if (splash) {
    splash.remove();
  }
}

window.hideLoadingSplash = hideLoadingSplash;

{{flutter_js}}
{{flutter_build_config}}

_flutter.loader.load({
  onEntrypointLoaded: async function (engineInitializer) {
    const appRunner = await engineInitializer.initializeEngine();
    await appRunner.runApp();
  },
});
