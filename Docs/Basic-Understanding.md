*Document Written By: Ralph Desir*

## Basic Understanding

+ [Introduction](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Basic-Understanding.md#introduction)
+ [Where to get it?](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Basic-Understanding.md#where-to-get-it)
+ [Conclusion](https://github.com/ralph-builds-exe/Game/blob/stable/Docs/Basic-Understanding.md#conclusion)

---

### Introduction

By default The Game Platform is designed to be modded. It's just as important for players to be able to *code* their
games as the developers. Ruby was chosen for this reason! Ruby is flexible and easy to learn and write! The Game Platform is
**NOT** designed to run libraries and packages like *Ruby* does with *RubyGems* or *Javascript* does with *NPM*.
It's developed for how game studios(indie or AAA) actually develop games; they build frameworks to re-use and upgrade.
A studio developing open-world games, doesn't need the same things that a studio developing first person shooters need.
This design makes it trivial to unite tool development with game development! A game can have a specific graphics
editing tool, be just a menu option away while editing the game in the same window! These tools can easily be left in the
game for modders/players to use them! ***As you can see modding is a first class citizen!*** Lastly, game development as
well, as game playing shouldn't be such an expensive hobby! So The Game Platform is built with mruby's
[vm](https://github.com/mruby/mruby/blob/master/doc/internal/architecture.md#virtual-machine) which allows games to run with
a very low-memory footprint. Games made with this framework are a good fit for the beefiest gaming rigs, as well as a simple
Raspberry PI! Games can be made and played anywhere! So to summarize, The Game Platform is made to be:

+ Trivially modded
+ Easily Shareable
+ Easy to code for both developers and modders/players alike!
+ Games can be played and developed anywhere!

If one really wanted to for whatever reason a game can be made to be more proprietary, and if one really wanted to(there may
be good reasons for that, I don't know.) This can be done by:

+ Compiling the scripts into bytecode
+ Packing the project in a custom encrypted archive format
+ etc.

In reguards to the above case of using The Game Platform to create proprietary software, I think I said it best in the
`CONTRIBUTING.md` document:

> Lastly, interpreters are ostensibly open platforms, but The Game Platform doesn't have to be. If so desired, one can reap the
benefits of the fast development provided by the on-the-fly execution of programs, and ship a custom propritary archive
using Physfs. The Game Platform interpreter can also run compiled bytecode, so for some developers an ideal shippment may
be byecode in an encrypted archive format. I personally don't recommend this, because things like this are basically a cat
and mouse game, but I understand that for some it may not be a choice, higher ups may demand it, so I give a way to do it.

---

### Where to get it?

If you have any game made to run on this platform then you'll trivially have a copy that you can take and do what you want
with. The Game Platform itself uses the [MIT LICENSE](https://github.com/ralph-builds-exe/Platform/tree/stable?tab=MIT-1-ov-file), which means you can use it for both fun or for profit
(hopefully both.) If you also use code from another project as well, then be aware of their licensing terms! Also, I don't
distribute any official pre-built binary packages. You must [compile from source](https://github.com/ralph-builds-exe/Platform/blob/stable/Docs/Build-From-Source.md)!

---

### Conclusion

This platform has a **VERY** opinionated design, so it won't be for everybody but if anything in the above sections are
appealing to you, then give it try! Game development should be fun, and should be able to be done on any kind of computer.
Why does one need the latest and "greatest" metal to play or develop games anyway? Games on our old GameBoys were more fun
than many of these pay-to-win, lootbox-driven games of today! Screw DRM! Game should be shareable between friends(although
I wouldn't trust randos online, unless it's coming from a trusted platform or vendor)! Anyways happy hacking!


### Further Reading

[CONTRIBUTING](https://github.com/ralph-builds-exe/Game/blob/stable/CONTRIBUTING.md)
