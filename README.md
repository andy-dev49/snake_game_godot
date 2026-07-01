# 🐍 Classic 2D Snake Game (Godot Engine)

A classic 2D Snake game built from scratch using **Godot Engine 4.6** and **GDScript**. The project features custom grid-based movement logic, automated dynamic food spawning, and a smooth screen-wrapping mechanic.

---

### 🎮 Gameplay Mechanics & Visuals

Here are key gameplay sequences visualized from the current Godot implementation:

#### 1. Smart Screen Wrapping (Using `fposmod`)
Visual representation of the seamless screen-wrapping mechanic. The snake head strikes a screen edge and instantly teleports to the opposite boundary without any logic breaks, allowing the endless loop.

<img width="800" height="450" alt="snake_game1" src="https://github.com/user-attachments/assets/369cd200-9a9b-4993-8da0-b97db8e34664" />


#### 2. Classic Gameplay: Eating & Self-Collision
A classic gameplay loop showing the snake navigating to the red apple, consuming it (Score increase, new segment added), and then immediately failing the game upon self-collision (hitting its own tail).

<img width="800" height="450" alt="snake_game2" src="https://github.com/user-attachments/assets/404e9305-64c4-4db4-83ca-009351b3be0e" />


#### Feature Details:
* **Grid-Based Movement System:** The game operates on a precise 20x20 grid with cells sized at 50px, ensuring absolute accuracy for collision and movement.
* **Follow-The-Leader Logic:** Tail segments dynamically track and inherit the exact previous grid position of the leading segment ahead of them on every timer tick.
* **Safe Anti-Spawning Food System:** Food randomly relocates upon consumption, utilizing a safety verification loop (`while` constraint) to ensure it never spawns directly on top of the snake's body.
* **Dual Control Response:** Implements responsive direction locking to prevent the snake from reversing into its own neck accidentally.

---

### 🛠️ Technical Implementation Details

#### State Management
* **`snake_data` (Memory Vector Array):** Manages the pure mathematical grid coordinates of the snake to process logic instantly.
* **`snake` (Node Array):** Manages the actual instantiated visual scenes on the screen, updating their pixel positions dynamically based on memory data.

#### The Game Loop
1. **`_on_timer_timeout()`:** Ticks forward to duplicate coordinates into `old_data`.
2. **Head Updates:** Moves the head based on inputs, checks self-collision, and updates node transforms.
3. **Growth Handling:** Instantiates and appends a new tail block seamlessly at `old_data[-1]` upon eating an apple.

---

### 📂 Project Files Included

* `snake_main.gd`: The core game controller handling the global loops, grid manipulation, timers, and node spawning.
* `HUD.tscn`: Custom user interface managing the reactive score label updates and the game-over menu overlay.

---
_Developed by Andy_dev as part of my 2D Game Development & GDScript learning journey._
