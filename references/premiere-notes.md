# Premiere Pro working notes

Read this before connecting, importing in bulk, or exporting. The notes assume a Premiere Pro MCP connector that runs through a panel inside Premiere. Tool names may differ in yours.

## Connection
- Verify the connection at the start, after the project is saved under a new name, after a restart, and before an export. The panel can stop at any of these points.
- If it is down, reopen the panel yourself when you have permission to control the screen. Otherwise ask the user.
- Find the exact menu name before giving instructions: read the `<Menu>` value in the extension's `CSXS/manifest.xml`. It can differ from the name in the connector's error message. The panel is under **Window > Extensions**.
- Check evidence as well as the reply. If the user says the panel is open but the connection fails, look for the panel's process, Premiere's start time and recent bridge activity, then explain kindly what you found.
- While waiting for a click, watch for the connection in the background and carry on as soon as it returns, without needing another message.
- If several Premiere versions are installed, use the version that is running and its matching Media Encoder presets.
- If reopening once does not work, do not keep asking for the same click. Suggest saving, restarting Premiere and reopening the panel, or give steps for a manual export.
- Do useful offline work while waiting, such as checking media or preparing graphics.

## Restarting Premiere safely
1. Ask the user before closing Premiere, and have the project saved first.
2. Confirm the save: the project file has a new modified time, opens or decompresses cleanly, and contains the right sequence and latest assets.
3. Make a backup copy of the project file.
4. Quit normally. If that fails, tell the user before trying anything stronger. Force quitting is a last resort and needs their clear OK.
5. Reopen the project, then check the panel. It may not load by itself.

## Editing safely
- Check the active sequence's name inside every script before it changes anything.
- After moving clips, confirm the clip count, sync and total length.
- Import graphics in small batches. A large import can time out even though it is still working, so check what arrived before repeating it, or you will create duplicates.
- For image sequences, set the frame rate to match the timeline.
- Fit logos and stills to the frame. 4K assets land oversized in a 1080p sequence.
- Do not leave linked media in Downloads. Ask before moving the user's files; copying into the project folder is safer.
- If another Adobe app has an unsaved project open, leave it alone.

## Graphics
- Render graphics with a transparent background and look at one on the timeline before importing them all. An opaque background hides the speaker.
- Check early frames of animated titles for font fallback.
- Rendered image sequences cannot be reworded in Premiere. Tell the user, and offer to remake them.

## Exporting
- Queueing a render returns at once. "Queued" does not mean finished.
- Keep Premiere and Media Encoder open until the file is verified.
- A sidecar file ending in `._00_` beside the export means Premiere is still finalizing. Do not delete or use either file yet.
- Before queueing, check the sequence name, length, clip and effect counts, muted tracks and offline media.
- To prove that quiet effects reached the export, subtract the previous version's audio from the new one. Only the added sounds should remain. Run long audio comparisons in the background.
- Before swapping in a replacement, confirm the new file has passed every check, then replace the old file in a single move.
- Timeline gap warnings can be harmless when a lower track covers the gap. Check a frame there.

## Suggested project folders

```text
Episode/
├── 01_Footage/      one folder per camera, card folders kept whole
├── 02_Audio/        voice, music, effects
├── 03_Graphics/     titles, cards, patches, logos
├── 04_Project/      Premiere project files
├── Previews/        one folder per version
└── Exports/         finished videos
```

Suggest this layout; do not reorganize existing files without permission. Moving footage makes Premiere ask to relink it.
