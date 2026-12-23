# mattwarneke.github.io

Static site for my browser games. There is no build step and nothing to install: GitHub Pages serves `master` as it is.

## Preview

```powershell
node tools/serve.mjs
```

Then open http://localhost:8080. Opening the HTML files directly won't work, because Unity builds need a web server.

## Update a Unity game

1. In Unity, set **Player Settings > Publishing Settings > Compression Format** to **Disabled**. The Unity version needs the WebGL (Web) Build Support module, from Unity Hub.
2. Build for WebGL into an empty folder.
3. Import it, preview it, then deploy:

```powershell
.\tools\import-unity-build.ps1 -Game JoJosAdventure -From "C:\path\to\export"
```

```powershell
.\tools\deploy.ps1 "Update JoJo"
```

If PowerShell blocks the scripts, run them with `powershell -ExecutionPolicy Bypass -File <script> ...`.

## Add a game

Copy an existing game's `index.html` into a new folder, edit the text, import the build, then add a link and picture to the home page `index.html`.
