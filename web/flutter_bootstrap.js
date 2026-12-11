{{flutter_js}}
{{flutter_build_config}}

// The engine downloads fallback fonts for glyphs Roboto lacks (emoji, other
// scripts) from fonts.gstatic.com. Pointing it at a local folder that does
// not exist keeps every request on this server; those glyphs show as boxes.
_flutter.loader.load({
  config: {
    fontFallbackBaseUrl: 'no-font-fallback/',
    wasmAllowList: { gecko: true },
  },
});
