*Document Written By: Ralph Desir*

In the `Examples` folder are a few examples of scripts demonstrating some things *The Game Platform* can do. Each script has
its own compiled bytecode file. After compiling the build, you can navigate to the `Examples` folder and run each script
on The Game Platform. You'll have to specify each script as the starter script/entry point.

#### How to run each script:

**Description:** Use the 'z' key to start recording and the 'x' key to turn off recording.
```sh
GAME_START_PATH="AudioRecorder.rb" ../game
```

**Description:** Stream video from your camera, and save a frame when the 'z' key is pressed.
```sh
GAME_START_PATH="Camera.rb" ../game
```

**Description:** Renderer.fill_line is used to create a gradient color rectangle.
```sh
GAME_START_PATH="FillLine.rb" ../game
```

**Description:** Use the first gamepad to move a rectangle around the screen in all directions with rumble effect for gamepads
that have rumble.
```sh
GAME_START_PATH="Gamepad.rb" ../game
```

**Description:** Audio playback demonstration.
```sh
GAME_START_PATH="Sounds.rb" ../game
```

**Description:** Display three sprites.
```sh
GAME_START_PATH="Sprites.rb" ../game
```

---

#### How to run each compiled script:

**Description:** Use the 'z' key to start recording and the 'x' key to turn off recording.
```sh
GAME_START_PATH="AudioRecorder.mrb" ../game
```

**Description:** Stream video from your camera, and save a frame when the 'z' key is pressed.
```sh
GAME_START_PATH="Camera.mrb" ../game
```

**Description:** Renderer.fill_line is used to create a gradient color rectangle.
```sh
GAME_START_PATH="FillLine.mrb" ../game
```

**Description:** Use the first gamepad to move a rectangle around the screen in all directions with rumble effect for gamepads
that have rumble.
```sh
GAME_START_PATH="Gamepad.mrb" ../game
```

**Description:** Audio playback demonstration.
```sh
GAME_START_PATH="Sounds.mrb" ../game
```

**Description:** Display three sprites.
```sh
GAME_START_PATH="Sprites.mrb" ../game
```
