*Document Written By: Ralph Desir*

![Header](https://i.imgur.com/m6hEuEI.png)

### The Game Platform

### Introduction

*The Game Platform* is a lightweight *Ruby interpreter* based on [*mruby*](https://mruby.org/) and its low-memory footprint
[virtual machine](https://github.com/mruby/mruby/blob/master/doc/internal/architecture.md#virtual-machine). It's built
on top of [*sdl3*](https://github.com/libsdl-org/SDL) and [*physfs*](https://github.com/icculus/physfs) for built-in
hardware and filesystem abstraction. This makes it good for:

+ Game Engines
+ Home Labbing
+ Embedded Systems
+ Robotics
+ Desktop and Mobile Applications
+ *etc*...

### Dependencies

The Game Platform depends on these packages:

+ [`game-mruby`](https://github.com/ralph-builds-exe/game-mruby)
    + A Custom Ruby Configuration
        + Selected Ruby Standard Library components
        + Ruby's Metaprogramming Features
+ [`sdl3`](https://github.com/libsdl-org/SDL/tree/release-3.4.x)
    + Cross-platform multimedia library
    + Provides a unified API for graphics, input, audio, and other platform facilities
+ [`physfs`](https://github.com/icculus/physfs/tree/stable-3.2)
    + Abstract virtual filesystem
    + Provides a unified interface for accessing files from directories, archives, and other
    sources
+ [`sdl3-mixer`](https://github.com/libsdl-org/SDL_mixer/tree/release-3.2.x)
    + Audio mixing library for SDL3
    + Provides additional functionality for playing and mixing audio

---

### Getting Started

*Ruby is required to run the `rake` tasks. To get a list of each task as well as a brief description run this command:*
`rake -T`.

#### Build (Silently):

```ruby
rake -s
```

To get started go to the file called `Start.rb` and paste in this code:

```ruby
Log.info 'Hello, world!'
```

Then run by running this command in the terminal:

```sh
./game
```

#### Install (Silently):
*The default install path is to `$HOME/.local`. This can be changed by using the `PREFIX` environment variable.*
```ruby
rake -s install
```

---

You don't have to read these documents in any specific order, but if you did you could read them in this order:

### Foundational Knowledge

+ [Basic Understanding](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Basic-Understanding.md)
+ [CONTRIBUTING](https://github.com/ralph-builds-exe/Game/blob/stable/CONTRIBUTING.md)

### Creating A Build

+ [Rakefile](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Rakefile.md)
+ [Build From Source](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Build-From-Source.md)

### Reference Documentation

+ [Environment Variables](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Environment-Variables.md)
+ [Native API](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Native.md)
+ [Internal C API](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Internal.md)
+ [Properties](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Properties.md)
+ [General Subsystem](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/General-Subsystem/General-Subsystem.md)
+ [Graphics Subsystem](https://github.com/ralph-builds-exe/Game/tree/stable/Docs/Graphics-Subsystem/Graphics-Subsystem.md)
+ [Audio Subsystem](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Audio-Subsystem/Audio-Subsystem.md)
+ [Input Subsystem](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Input-Subsystem/Input-Subsystem.md)
+ [Testing Framework](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Tests.md)
+ [Examples](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Examples.md)
