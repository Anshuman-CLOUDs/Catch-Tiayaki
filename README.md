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