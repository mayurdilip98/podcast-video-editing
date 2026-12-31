# Premiere Pro working notes

Read this before connecting, importing in bulk, or exporting. The notes assume a Premiere Pro MCP connector that runs through a panel inside Premiere. Tool names may differ in yours.

## Connection
- Verify the connection at the start, after the project is saved under a new name, after a restart, and before an export. The panel can stop at any of these points.
- If it is down, only the user can reopen the panel. Give the exact menu name. Look under **Window > Extensions** for the installed name, because it may differ from the connector's own error message.
- If reopening once does not work, do not keep asking for the same click. Suggest saving, restarting Premiere and reopening the panel, or give steps for a manual export.
- Do useful offline work while waiting, such as checking media or preparing graphics.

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
