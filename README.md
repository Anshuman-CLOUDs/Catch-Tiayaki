# Catch Taiyaki

A 2D arcade catching-and-dodging game built in **Godot 4.x** for **Hack Club**, where you play as a cat catching falling taiyaki while surviving escalating hazards.

## Features

* **Player Movement & Bounds**: Smooth horizontal `CharacterBody2D` movement clamped to the viewport edges so the cat stays on screen.
* **Scoring & Survival Timer**: Tracks score, elapsed survival time (`MM:SS`), and a 4-life system.
* **Frog Hazard (Score 10+)**: Once you reach a score of 10, a `FrogTimer` unlocks and drops falling `Frog` hazards every 5 seconds—colliding with a frog costs 1 life, while missing one does not.
* **Game Over & Restart**: Stops background music (`BGM`), plays `GameOverSFX`, halts spawn timers, and displays a `RestartButton` that reloads the current scene.
* **Audio Feedback**: * **Audio Feedback**: Includes `BGM`, `CatchSFX`, `MissSFX`, `FrogSFX`, and `GameOverSFX`.

## Project Structure

```text
catch-taiyaki/
├── main.tscn          # Main game scene, HUD labels, timers, audio players, restart button
├── main.gd            # Game loop, spawning, scoring, lives, hazard unlock, game-over flow
├── player.tscn / .gd  # Player cat (CharacterBody2D) with screen-clamped movement
├── taiyaki.tscn / .gd  # Collectible falling fish (Area2D)
├── frog.tscn / .gd    # Falling hazard (Area2D) unlocked at score 10
├── label.gd           # Label helper script
└── project.godot      # Godot 4 project configuration