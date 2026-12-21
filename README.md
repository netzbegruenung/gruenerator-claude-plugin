# Grünerator: OpenAI package manifests

This branch holds only the manifests of the OpenAI plugin package: `plugin.json` (Agent Plugins format, OpenAI fields under `extensions.com.openai`), `mcp.json` (OAuth with dynamic client registration) and `assets/icon.png`. The Claude plugin directory refuses files outside its allowed list, so they cannot live on `main`.

The skills are shared and live on `main`. Build the upload ZIP from a checkout of this branch with `scripts/build-openai-zip.sh`; it takes the skills from `origin/main`.

```bash
scripts/build-openai-zip.sh
```

Test access and the demo video do not go into the ZIP; they are entered in the dashboard under "Prüfdetails". The domain check is served at `https://gruenerator.eu/.well-known/openai-apps-challenge` (Challenge Base URL `https://gruenerator.eu`).
