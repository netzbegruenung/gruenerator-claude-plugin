# Grünerator: OpenAI package manifests

This branch holds only the manifests of the OpenAI plugin package: `plugin.json` (Agent Plugins format, OpenAI fields under `extensions.com.openai`), `mcp.json` (OAuth with dynamic client registration) and `assets/icon.png`. The Claude plugin directory refuses files outside its allowed list, so they cannot live on `main`.

The skills are shared and live on `main`. Build the upload ZIP from a checkout of this branch with `scripts/build-openai-zip.sh`; it takes the skills from `origin/main`.
