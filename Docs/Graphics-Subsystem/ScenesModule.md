*Document Written By: Ralph Desir*

## Scenes Module

`Scenes` manages the high-level flow control of the game, for example:

```ruby
# Data is expected to be a Hash table!

data = {foo: true, bar: false}

Scenes.call next_scene, with_this: data
```

When data is being passed back to a returning scene, you can pass data back to the returning scene like this:

```ruby
Scene.return from: SceneSave, with_this: data
```

Once returning back from the scene a clone of that data can be retrieved like this:

```ruby
Scene.return_data
```

In the returning scene once the data is returned, you must clear the data like this:

```ruby
Scene.clear_return_data
```

This is useful for avoiding using data that may have been set previously, but isn't needed currently.

### Scene Specification

```ruby
class SceneA
    # Data is expected to be a Hash table.
    def initialize(data={})
    end

    # Everything below is optional.

    # For any pre processing that needs to be done before draw is sent to Renderer.
    # For example: saving a screenshot to disk.
    def before_update
    end

    # Advance scene state.
    def update
    end

    # For any post processing that needs to be done after draw is sent to Renderer.
    def after_update
    end
end
```

---

### Methods

+ [`Scenes.update`](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Graphics-Subsystem/ScenesModule.md#definition)
+ [`Scenes.goto`](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Graphics-Subsystem/ScenesModule.md#definition-1)
+ [`Scenes.call`](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Graphics-Subsystem/ScenesModule.md#definition-2)
+ [`Scenes.return`](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Graphics-Subsystem/ScenesModule.md#definition-3)
+ [`Scenes.current`](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Graphics-Subsystem/ScenesModule.md#definition-4)

---

### Definition

```ruby
Scenes.update
```

Advance the scene state. As a general, this is called once per frame.

**Example:** How its implemented.
```ruby
module ::Scenes
  @scene = nil

  def self.update
    @scene&.before_update

    Renderer.update

    @scene&.update

    Renderer.draw

    @scene&.after_update
  end
end
```

### Return

`Object`

---

### Definition

```ruby
Scenes.goto scene, with_this: data
```

Performs a direct transition to the specified `scene`. Optionally you can send `data` with the specified scene.

### Return

`Object`

---

### Definition

```ruby
Scenes.call scene, with_this: data
```

Performs a transition to the specified `scene` by pushing the current scene to an internal stack. This means that scene can
be returned to, using: `Scenes.return`. Optionally you can send `data` with the specified scene.

You can inspect the stack by using: `Scenes.stack` and `Scenes.empty?`.

### Return

`Object`

---

### Definition

```ruby
Scenes.current
```

Get the current scene.

### Return

`Object`
