# Lua inside Minecraft

A Lua interpreter that runs in vanilla Minecraft Java 26.3 and 26.4. No mods and no server plugins: the lexer, the compiler and the virtual machine are all Minecraft commands, in one data pack.

[![Watch the demo: Lua running inside Minecraft](https://i.ytimg.com/vi/AfAEGDoBuHc/maxresdefault.jpg)](https://www.youtube.com/watch?v=AfAEGDoBuHc)

*Click to watch the 45-second demo on YouTube.*

It is written in [**slab**](https://github.com/HeavyLvy/slab), a small typed language that compiles to data packs, and it exists to show what slab can do. The whole interpreter is about 4,000 lines of slab, tests included, which become about 1,250 `.mcfunction` files.

```lua
-- type this in game, press Run
for i = 1, 20 do
  mc.command("setblock ~" .. i .. " ~" .. i .. " ~ gold_block")
end
print("built some stairs")
```

## Try it

1. Download `lua.zip` from the [latest release](https://github.com/HeavyLvy/slab-lua/releases/latest). Release 0.1.0 is for Minecraft 26.3; for 26.4, [build it](#build-it) yourself.
2. Put it in your world's `datapacks` folder. Leave it zipped.
3. Open the world with cheats on (or `/reload`), and run `/function lua:editor`.

Paste in one of the [examples](examples):

| Example | |
|---|---|
| [`helix.lua`](examples/helix.lua) | builds a rainbow double helix in a few seconds |
| [`mandelbrot.lua`](examples/mandelbrot.lua) | draws the Mandelbrot set out of concrete in about a minute |
| [`lightning.lua`](examples/lightning.lua) | an ability: sneak to strike lightning where you look |
| [`double_jump.lua`](examples/double_jump.lua) | an ability: press jump again in the air (in survival) |

The abilities keep running until you press Stop.

| Command | |
|---|---|
| `/function lua:editor` | open the editor (needs cheats or op) |
| `/function lua:status` | what is running, for how long and on which line, with buttons to stop, run or edit |
| `/function lua:run` | run the program in the editor |
| `/function lua:stop` | stop the running program |
| `/function lua:demo` | run a small example |
| `/scoreboard players set #g.state__speed lua 2000` | instructions per tick (default 750); more is faster, too many makes the game lag |
| `/function lua:_uninstall` | remove everything, then disable the pack |

The pack raises the world's `max_command_sequence_length` game rule to 1,000,000. `_uninstall` puts the old value back.

The editor keeps its text in the world. Run, Stop, "Save and close" and Escape all save it, so it is there the next time, also after leaving the game. It holds one program of up to 16,000 characters, and one program runs at a time: Run replaces the one that is running.

Without the text box: `/data modify storage lua:globals input set value "print(1 + 1)"`.

`mc.command("summon zombie")` runs a command as the player who opened the editor, where they stand. It returns whether it worked, and the command's result. `mc.wait(20)` sleeps for 20 ticks (one second), so a program can keep running without slowing the game down.

## What works

Local and global variables, all operators except the bitwise ones, `if`, `while`, `repeat`, both kinds of `for`, `break`, functions, closures, varargs, multiple results and assignment, tables, methods (`a:b()`), long strings and comments, and errors with line numbers.

* basic: `print type tostring tonumber pairs ipairs next select error assert unpack`
* `math`: `floor ceil abs max min sqrt sin cos random tointeger pi maxinteger mininteger`
* `string` (also as methods): `len sub upper lower rep reverse byte char format find`
* `table`: `insert remove concat unpack`
* `mc`: `command wait`

## What is different from real Lua

* Ints are 32-bit and wrap around. Floats are 32-bit (about 7 digits), with no `inf` or `nan`: dividing by zero is an error.
* Not there: metatables, `pcall`, coroutines, `goto`, bitwise operators, `table.sort`, `require`, `io`, `os`. `string.find` looks for plain text, not patterns. `string.format` knows `%d %i %s %f %.Nf %%`.
* Memory is only freed when a program ends, so one that runs for hours while making tables keeps growing.

## How it works

```mermaid
flowchart LR
    input[text box] --> lexer --> parser --> vm
    vm --> library
    library --> chat
    library --> commands[Minecraft commands]
```

| File in `src/` | |
|---|---|
| `main.slab` | the commands above |
| `textbox.slab` | the editor and the program saved in it |
| `runner.slab` | the task that does all the work, a slice per tick |
| `lexer.slab` | text to tokens |
| `parser.slab` | tokens to instructions, with its recursion written out as a stack so it can pause |
| `ops.slab` | the instruction set |
| `vm.slab` | runs the instructions |
| `numbers.slab`, `tables.slab`, `text.slab` | arithmetic, tables, strings |
| `library.slab` | the built-in functions |
| `state.slab` | value and instruction formats, all shared state |

Things to know before changing it:

* Raw commands reach slab's globals by name (`lua:globals state__stk`). Renaming a global means renaming it there.
* `data modify` fails when the value does not change, so its result only means something if the target was cleared first.
* `"` and `\` inside Lua strings are stored as U+E000 and U+E001, because they would break the commands they are pasted into.
* To put such text in a command with real quotes, use `text::escaped`. It explains why that takes several rounds.
* Tick code must only act on positive tests (`what > 0`, not `what == 0`): after `_uninstall` the scoreboard is gone and every test is false.
* slab would charge every instruction for the slowest one, so `runner.slab` paces itself with `speed` and `task-budget` in `Slab.toml` only means "one slice per tick".

## Build it

```text
slab build --zip                    # build/26.4/lua.zip, for the newest version in Slab.toml
slab build --all --zip              # one for each version: build/26.3/lua.zip, build/26.4/lua.zip
slab build --minecraft 26.3 -o "<minecraft folder>/saves/<world>/datapacks/lua"  # straight into a world
```

## Tests

You need [slab](https://heavylvy.github.io/slab/guide/getting-started.html) 0.3 or newer, Java 25 or newer, Python and `lua5.4`. Every `tests/*.lua` runs in a real Minecraft server, and its output is compared with that of `lua5.4`. After adding or changing one:

```text
python3 tools/make_tests.py
slab test --accept-eula --all   # on 26.3 and 26.4; downloads the servers; add --java PATH if `java` is older
```

## About

Made by [HeavyLvy](https://github.com/HeavyLvy) with the help of an AI coding assistant, which wrote most of the code. The test suite compares it with real Lua on a real server.

Licensed under the [Apache License 2.0](LICENSE). Not an official Minecraft product, and not approved by or associated with Mojang or Microsoft.
