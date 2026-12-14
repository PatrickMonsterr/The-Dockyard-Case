# The Dockyard Case

**A first-person noir escape room made in Unreal Engine 5.8, built entirely with Blueprints.**

![Main menu](docs/screenshots/main_menu.jpg)

You wake up on the floor of your own office above the docks. The door is locked from the outside, and a note on the desk says someone will be back in ten minutes. Evidence of the dockyard theft and the key to the upstairs door are locked in the safe. Find the code, open the safe and get out before they return.

> University project for the *Game Engines* (Silniki gier) course. The in-game text is in Polish.

---

## Screenshots

| | |
|---|---|
| ![Office](docs/screenshots/office.jpg) | ![Desk](docs/screenshots/desk.jpg) |
| **The office.** The whole game takes place in one detailed room. | **The desk.** A book, a coffee cup and other everyday objects hide clues. |
| ![Evidence board](docs/screenshots/evidence_board.jpg) | ![Safe](docs/screenshots/safe.jpg) |
| **Evidence board.** Part of the code is pinned somewhere among the clippings. | **The safe.** Four digits stand between you and the exit. |

![Story intro](docs/screenshots/intro.jpg)
*The story intro reveals the setup one line at a time before the timer starts.*

![Stairs](docs/screenshots/stairs.jpg)
*The way out: the door at the top of the stairs.*

---

## Gameplay

- **10-minute timer.** The countdown starts after the intro and stops while the game is paused.
- **Random safe code.** A new 4-digit code is generated every playthrough and split across two clues, so you can't memorise the answer.
- **A chain of puzzles.** Each clue unlocks the next: a note points to a hiding place, which holds a key, which opens a drawer, and so on until you reach the safe.
- **3D item inspection.** Pick up photos, cards and notes and rotate them with the mouse. Some clues are only on the back.
- **Hidden objects.** Turn the coffee cup to look inside and click what's lying at the bottom.
- **Highlighting and prompts.** Interactive objects get an outline and an on-screen prompt when you look at them.
- **Win and lose endings,** each with its own noir title card, plus restart, main menu and quit options.

## Controls

| Key | Action |
|---|---|
| `W` `A` `S` `D` / mouse | Move / look around |
| `E` | Interact / close a window |
| `LMB` (hold) | Rotate the inspected item |
| `LMB` (click) | Pick up / select (e.g. the key in the cup) |
| `Q` | Close all windows |
| `Esc` | Pause menu (use `P` when playing in the editor) |

---

## Technical overview

- **Engine:** Unreal Engine 5.8, Blueprints only (no C++), Lumen lighting.
- **Game logic (`BP_EscapeGameMode`):** timer, random code generation and splitting, win/lose flow, main menu → intro → gameplay → pause → end screen.
- **Interaction system (`BP_Hotspot`):** one configurable actor drives every interactive object. Each instance sets its action type, required item, messages, note text and code part in the editor.
- **Player (`BP_FirstPersonCharacter`):** inventory, outline highlighting with custom depth, the inspection system with background blur, and keyboard and mouse input.
- **Inspectable items (`BP_CodeItem`, `BP_CupItem`):** 3D props spawned in front of the camera. `BP_CodeItem` writes the random digits onto the item at runtime.
- **UI (UMG):** main menu, story intro, HUD, note window, safe keypad, pause menu and end screen. The art is custom noir artwork (typewriter type, rubber stamps, worn paper).

### Project structure

```
Content/
├── Dockyard/
│   ├── Blueprints/      BP_EscapeGameMode, BP_Hotspot, BP_CodeItem, BP_CupItem
│   ├── Items/           materials and textures for inspectable items
│   └── UI/              WBP_MainMenu, WBP_Intro, WBP_Pause, WBP_End, WBP_Note, WBP_Keypad
│       └── Textures/    menu, intro and UI artwork
├── FirstPerson/Blueprints/BP_FirstPersonCharacter
├── UI/WBP_HUD
└── DetectiveOffice/Levels/L_DetectiveOffice   ← main map
SourceArt/               source PNGs for all custom textures
Zbuduj_Gre.bat           one-click Shipping build
```

---

## Getting started

**Requirements:** Unreal Engine 5.8, [Git LFS](https://git-lfs.com), Windows.

```bash
git clone https://github.com/PatrickMonsterr/Sprawa-Dockyard.git
cd Sprawa-Dockyard
git lfs pull
```

1. Open `PROJEKT_ROOM.uproject` in Unreal Engine 5.8.
2. Press **Play**. The game starts from the main menu on `L_DetectiveOffice`.

### Building

Run `Zbuduj_Gre.bat`. It packages a Shipping build to `Documents\GRA\Windows\` without needing Visual Studio or the Windows SDK. The game uses High scalability with 67% render resolution by default (`Config/DefaultGameUserSettings.ini`).

---

## Credits

- **Design, Blueprints, UI and custom artwork:** Patryk Budniok
- **Office environment:** *Detective Office* asset pack from [Fab](https://www.fab.com), used under the Fab license. Because of this license the repository is private and the pack is not redistributable.
- **Fonts used in the UI artwork:** Anton, Crimson Text (SIL OFL) and Latin Modern Mono (GUST Font License).
