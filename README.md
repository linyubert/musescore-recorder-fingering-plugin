# MuseScore Recorder Fingering Plugin

A MuseScore plugin that reads every note in a score and prints the matching recorder fingering underneath it, as a vertical column of hole numbers.

Written for recorder teaching in Taiwanese primary and junior high schools, this is one of the teaching tools from **Dato Music Lab** (https://datomusiclab.dpdns.org).

## What it does

**One click, whole score.** Scans every note and labels the holes — nothing typed by hand.

**Vertical layout.** Numbers run top to bottom, mirroring the physical arrangement of holes on the instrument, and gaps are preserved where a hole is left open. A student can hold the printout next to the recorder and match it position for position.

**Baroque fingering.** Uses the standard Baroque (B) system by default — for example, `01234 67` for F.

**No collisions.** Text is placed at absolute coordinates, which avoids MuseScore's usual problem of adjacent labels shoving each other out of alignment.

## Install

1. Click the green `Code` button above, choose `Download ZIP`, and unzip it.
2. Copy `高音笛殺手.qml` into your MuseScore plugin folder:
   - **Windows** — `C:\Users\<username>\Documents\MuseScore3\Plugins` (use the matching folder for MuseScore 4)
   - **macOS** — `~/Documents/MuseScore3/Plugins`
3. Restart MuseScore.
4. Open **Plugins → Plugin Manager**, tick this plugin in the list, and confirm.

## Usage

Open a score and choose **Plugins → 直笛手指編號(強制直式)**. The fingerings appear immediately.

The menu entry is in Chinese because the plugin ships with a Chinese-language interface, matching the classrooms it was written for.

## Related

[MuseScore Zhuyin Plugin](https://github.com/linyubert/musescore-zhuyin-plugin) writes Zhuyin solfège syllables under each note instead — the same idea, for singing rather than fingering.

## License

MIT — see [LICENSE](LICENSE).

## More from Dato Music Lab

Printed fingering charts are where recorder teaching starts; the studio also builds the practice half. Two browser games listen to a recorder through the microphone and detect the pitch in real time — one flies a plane to the right line of the staff, the other slices fruit when the note is correct, with a tuner showing whether the student is sharp or flat. All at **https://datomusiclab.dpdns.org**.
