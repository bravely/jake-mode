---
name: demo-video
description: Demo video of an app, recorded in a real browser with playwright-cli and attached to the PR. Use when asked for a demo video, a recording of a flow, or a bug repro on video.
metadata:
  experimental: true
---

# Demo video

A Demo video shows a person how an app behaves, by recording an agent driving it in a real browser. `playwright-cli` does the recording: read its skill's `references/video-recording.md` before you write the hero script.

## 1. Launch the app

When the project has a verification skill (a project skill named `verify-<app>`), use its Launch, Doctor and Cleanup steps and its feature map's drive recipes. Without one, start the app from the repo's own dev command. The app is launched when its Doctor check passes, or without one, when the page the flow starts on loads.

## 2. Plan the video

Write the one sentence the viewer should leave with, then one chapter per step of the flow, keeping only the chapters that move the viewer toward that sentence. Drive the real user path with the app's own data. For a bug, use the revision that has it and the steps that reproduce it. Then drive the flow once without recording. The plan is done when that dry run has reached the end of the flow and you hold every locator the hero script needs.

## 3. Record

Record the hero script with `playwright-cli run-code`, following `video-recording.md`: 1280x800, the animated cursor, a chapter card per chapter, and action callouts. Set the viewport to the video's size first, with `page.setViewportSize({ width: 1280, height: 800 })`. The browser opens at 1280x720, and a larger video gets a grey band below the page.

Run `playwright-cli` from a scratch directory, since it writes its snapshots and logs to `.playwright-cli/` in the working directory. Save the video as `~/Movies/demo-videos/<repo>/<branch>-<what-it-shows>.webm`.

## 4. Check the file

Pull frames from the video, one every two seconds:

```sh
ffmpeg -i <video> -vf fps=1/2 <scratch-dir>/frame-%02d.png
```

Read every frame. The video passes when every frame shows the app's page filling the frame, each chapter appears with the page state it names, and the file is under 10 MB, GitHub's video limit on free plans. A grey band, a blank page, an unintended error and a dev-server overlay each fail it. On a failure, fix the hero script, record again, and check again.

## 5. Clean up and hand over

Run the launch's cleanup, stopping only the processes this run started. The video stays.

Give the user the video's path. When the video belongs on a pull request, attach it with `gh`'s `--attach` flag: on `gh pr create` when you are opening the PR, and otherwise with `gh pr comment <number> --attach <video>` once the user has approved the comment's text. When the project had no verification skill, say that `/pstack:create-verification-skill` would save the next run from working out the launch.
