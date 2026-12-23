# Roadmap

One phase at a time. Each one ends with something working on the live site.

## 1. New site live (built, waiting to be published)

- Publish the static rebuild.
- Check both games and fullscreen on the live site.
- Archive the old React repo, which retires its vulnerable packages.

## 2. Visitor stats

- Add cookieless page counts, so no consent banner should be needed.
- Count game loads as well as page views.
- Later: count level starts and completions, sent by the games.

## 3. Automatic publishing

- Deploy the site with GitHub Actions on every push to `master`.
- Stop committing game builds here. Store each build as a release on its game's repo and have the deploy collect them.
- Check that every page and game file exists before a deploy goes out.

## 4. Unity builds in one command

- Install Web Build Support for the Unity version in use.
- Add a scripted web build to JoJo, extending its `tools/check.ps1`.
- Do the same for Labyrinth TD, then move it to the same Unity version.
- Try cloud builds once local ones are reliable.
- Replace the live JoJo only when the new version is ready to play.

## 5. Visual refresh

- Give the home page more personality, using art from the games.
- Better pictures or short clips for each game.
- Link previews for sharing, and a proper 404 page.

## 6. Progress and scores

- Confirm Labyrinth TD's saved levels, stars and high scores survive a refresh and a new build.
- Decide what JoJo should save.
- Online scoreboard, only if the stats show people are playing.

## Ideas

- Put `warlocks-game` on the site once it is playable. It needs no Unity build.
- A feedback link on each game page.
- Touch controls, or a clear "best on desktop" note on phones.
- Short write-ups on how each game was made.

## Open decisions

- Stats service: GoatCounter (recommended), Cloudflare Web Analytics or Google Analytics.
- Unity builds: on the PC (recommended to start) or in the cloud.
