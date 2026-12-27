# Plan: slab-lua

Status (2026-12-26): release 0.1.0 is out for Minecraft 26.3. The source passes `slab check` with slab 0.4 for 26.3 and 26.4 (14 modules, 213 functions, 0 warnings). slab-lua exists to show what slab can do; slab-linux is its bigger sibling.

## Next (each its own branch and pull request, tested in the game before and after with screenshots)
1. **No confirmation screen, no op.** Every Run or Escape-save sends a command that needs op, so Minecraft shows "Confirm Command Execution" each time, and players without op cannot use the editor. slab-linux solved the same problem: keys through `/trigger` and lines through a book (slab-linux commit db1c31a). Move the editor input to that, or to a book for the program text plus `/trigger` buttons for Run and Stop.
2. **Bug to check: the editor does not keep pasted text** after Escape and reopening, though the README says Escape saves. Seen in a recorder probe; reproduce in the game test first. It may be the confirmation screen above: without "Run Command", nothing is saved.
3. **Release 0.2.0** for 26.3 and 26.4, built with slab 0.4 (or 0.5 when it is out), with the in-game test from slab-linux (`tools/ingame`) run on the release build.
4. **Use slab 0.5 features** when they land (slab `docs/roadmap.md`): bit operators and `u32` where the interpreter does bit work by hand; text, dialog and string helpers instead of raw `/tellraw`, `/data` and `/dialog` lines. Floats and maps are not planned in slab yet, so `own-storage = "off"` stays.
5. **README:** say that the confirmation screen appears (until item 1 is done), and link slab-linux once it is public.

## Videos
The slab-lua Short is cut (33 s, Kokoro `af_heart` voice) with thumbnails. Post it now after one re-cut: open on the Mandelbrot being drawn, first line "This Mandelbrot is being drawn by Lua code, running inside vanilla Minecraft. No mods.", last line "It even runs Linux. Subscribe for that one.", end card about 1.5 s. Title: "I made Lua run inside vanilla Minecraft (no mods)". Related video link: the first slab Short. The full plan for all videos is in slab-linux `PLAN.md`, "Videos".
