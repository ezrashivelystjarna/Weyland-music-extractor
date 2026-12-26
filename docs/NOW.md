# Where things stand

Last updated: 2026-12-26

## Not done

- **ATTC's Run button sometimes opens an empty Terminal window and the app never starts.** Windows Terminal showed the window but had not started `start_gui.bat` over two minutes later (seen 2026-12-26). The same script through `conhost.exe` opened the app in about a second, three out of three. Fix: have `ground/launch.ps1` in the ATTC repo use `conhost.exe` instead of `wt.exe` for Run, then reinstall it. Unblocked by: the owner's yes, since it changes Run for every project. Until then, double-click `start_gui.bat`.

## Done on 2026-12-26

- `start_gui.bat` calls pip only when a library is missing, and shows its output. Before, a hidden pip run came before every launch. The missing-library path has not been run.

## What this is

A Windows desktop app (`gui.py`, customtkinter + yt-dlp + ffmpeg) that downloads YouTube audio or video and cuts albums into tracks using a track list found in the description or comments.

## Done on 2026-11-18

All three tasks are closed in the local task list (`tally list`).

| Task | What changed | Commit |
|------|--------------|--------|
| wme-4773d1 | Manual fallback when no track list is found: paste text, or read it from an image with Windows' built-in text recognition (`ocr.py`, `winsdk`). | `8a6aa9e`, `8fa4371` |
| wme-42108b | Automatic search now accepts `Title (start - end)` listings. Found with https://www.youtube.com/watch?v=Ry34Swxoq6Y, whose 40-track listing sits in a comment. | `8aeefee` |
| wme-c70ed4 | Dialog buttons can no longer be squeezed out of view; main action is highlighted; Ctrl+Enter proceeds; Ctrl+V with a copied image reads it. | `1830b50` |

## Git state (end of session, 2026-11-18)

- Everything above, plus the README and this note, is merged into `main` and pushed to GitHub (`origin/main` at `73f46e6`, a fast-forward).
- The branch `feat/manual-tracklist-fallback` is fully merged and still exists locally and on GitHub. Safe to delete; the owner has not asked for that.
- The checkout is on `main`. No agents or background jobs are running.
- This "Git state" section was added after the push, so `docs/NOW.md` itself has one small uncommitted edit.
- The task list is empty (`tally ready` shows nothing).
- Owner shorthand: "tcb" means update the docs, push the branch, merge into `main`, push `main`.

## What is verified, and what is not

- Verified by the owner on a real run: reading a track list from an image and proceeding to the cut.
- Verified by script, not through the app window: the automatic search returns 40 tracks for the video above.
- Tests: `python -m pytest -q` reported 25 passed at commit `1830b50`.
- Not verified: Ctrl+V with a real copied image, and Ctrl+Enter with a real key press (tested with stand-ins only).
- Never explained: why the owner first could not see the proceed button. Off-screen measurement at 150% scaling showed the old dialog fit with 15 px to spare. If it happens again, get a screenshot.

## Known limits

- Windows' text recognition can drop a time on a line, most often hour-format ones such as `1:02:30`. That line is then skipped unless corrected in the box.
- A comment with a single stray time range cannot beat a real listing (the comment with the most matches wins), but there is no dedicated test for that.
- On Python 3.13 the `winsdk` line objects crash if iterated directly; `ocr.py` indexes them with `get_at(i)` on purpose. Do not "tidy" that loop.

## Working-folder notes

- `.gitignore` has an uncommitted change and `.tally/` is untracked; both come from the local task list and were left alone on purpose.
- `push1.wav` and `push2.wav` are the owner's files; do not add, commit or delete them.
- This is a personal project: never run a plain `tally init` or `tally sync` here.

## Next

- Run the app on the video above and confirm the confirm dialog lists the 40 tracks without the manual box.
- Optional: pyflakes still reports unused imports in `gui.py`.
