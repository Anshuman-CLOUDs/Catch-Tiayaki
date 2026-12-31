# Catch Taiyaki

- A game made with godot_mono engine which uses GDscript programing language. In this game user controls a cat and catch falling tiayaki (fish) and dodges a green frog to protect their life. 

## Features

* **Player movement and scaling**: Player (cat) moves horizontally through the help of arrow key. Its speed scale every 5 points to keep up and catch faster falling tiayaki(fish).
* **Changins Spawn Rate**: Tiayaki's spwan rate increases every 5 points by `0.15s` to increase difficulty.
* **Scoring & Survival Timer**: 1 fish catch = 1 point and you can see the survival time as well.
* **Frog difficulty**: After reaching 10 points frogs start comming, which takes one life after colliding with it. Frog drop rate is 5 seconds
* **Game over & restart**: Default life count is 4 lifes when all the lifes are one games over sound comes and a restart botton becomes visible
* **Audio and SFX** Includes `BGM`, `CatchSFX`, `MissSFX`, `FrogSFX`, and `GameOverSFX`.

## AI Usage

* **Assistant**: Gemini
* **How it was used**: Guidance on GDScript implementation (scaling taiyaki spawn rate and player speed, frog hazard logic, and audio/state transitions).
* **Development**: All game scenes, asset integration, testing, and final code edits were built and verified manually in Godot 4.

## What Makes This Different from the Tutorial

This project started from a basic Godot 4 "catch the falling object" tutorial, which only covered basic player movement, spawning a single falling item, and incrementing a score. To make it my own, I added the following original features and mechanics:

* **Progressive Difficulty Scaling**: Every 5 points, both the taiyaki spawn rate (decreasing by `0.15s` down to a `0.4s` minimum) and the player's horizontal movement speed (scaling up to `1800.0`) increase dynamically.
* **Frog Hazard System (Score 10+)**: Added a second falling object (`Frog`) driven by its own `FrogTimer` that unlocks only after reaching a score of 10—colliding with a frog costs 1 life, while missing one does not.
* **4-Life System & Survival Timer**: Added a live `LivesLabel` counter, a `TimeLabel` tracking elapsed survival time (`MM:SS`), and full loss detection.
* **Game Over & Restart Flow**: Stops background music (`BGM`), halts spawn timers, plays `GameOverSFX`, and reveals a `RestartButton` that cleanly reloads the scene.
* **Audio Suite**: Integrated `BGM`, `CatchSFX`, `MissSFX`, `FrogSFX`, and `GameOverSFX`.
* **Web Export & Deployment**: Switched from the Godot .NET/C# build to the Standard GDScript build, configured HTML5 export templates (with thread support disabled for browser compatibility), and deployed a live playable build to itch.io.

## AI Usage Disclosure

* **AI Tool Used**: Gemini
* **How AI Was Used**:
  * Conceptual guidance and debugging hints for GDScript logic (dynamic spawn rate/speed scaling, `FrogTimer` unlock condition at score 10, and scene reload/audio transitions).
  * Troubleshooting the Godot 4 Web export (identifying why the `.NET`/`mono` build lacked Web templates and fixing local `file://` fetch errors).
  * Drafting documentation (`README.md` structure and the itch.io game description) I used ai for the structure but the content is written by me.
* **What I Did Manually**:
  * Assembled and configured all Godot scenes (`main.tscn`, `player.tscn`, `taiyaki.tscn`, `frog.tscn`), nodes, collision shapes, and inspector properties.
  * Sourced and integrated all art and audio assets (`BGM`, `CatchSFX`, `MissSFX`, `FrogSFX`, `GameOverSFX`).
  * Wrote, edited, and tested the final GDScript code locally and in the browser.
  * Set up the GitHub repository, itch.io page, and web build upload.