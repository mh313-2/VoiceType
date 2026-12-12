# VoiceType

macOS preview: local tinyasr dictation with a shared Svelte UI. [Builds](https://github.com/mh313-2/VoiceType/actions). See docs/acceptance.md for scope. Preview is not Developer ID notarized. The project is GPL-3.0-or-later and uses tinyasr (https://github.com/dkaraush/tinyasr), including its model files and Silero VAD. Upstream revision: 70ba462fabf7683f1da0252f8223a94396aca4f6.

Development: npm install; python3 scripts/icon.py; npm run tauri icon -- icon.png; bash scripts/models.sh; npm test; npm run tauri dev.
