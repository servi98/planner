# Planner

A daily planner, calendar and habit tracker that runs on your own laptop and phone. No account, no subscription, no server of yours to keep alive.

## Files

| File | What it is |
|---|---|
| `index.html` | the whole app |
| `manifest.webmanifest`, `sw.js` | make it installable and let it open offline |
| `icon-192.png`, `icon-512.png`, `icon-maskable-512.png`, `apple-touch-icon.png` | app icons |
| `planner.ico` | Windows shortcut icon |
| `Create Shortcut.bat`, `setup-shortcut.ps1` | build the Windows shortcut |
| `Open Planner.bat` | fallback launcher, local file only |

## Put it online, once

Both devices need to load the app from the same address. Pick either:

**Netlify Drop, about a minute.** Go to app.netlify.com/drop and drag the whole folder onto the page. You get an address like `https://something-random.netlify.app`. Rename the site in its settings if you want something you can type.

**GitHub Pages, if you would rather version it.** Make a public repo, upload the files to the root, then Settings, Pages, deploy from the main branch. The address is `https://<user>.github.io/<repo>/`. Only the app code is public. Your entries never live in the repo.

Either way, note the address.

## Install it

**Pixel.** Open the address in Chrome, tap the three dots, Add to home screen, then Install. It gets its own icon and opens without browser chrome. It works with no signal once it has loaded a first time.

**Windows.** Open the address in Chrome or Edge and click the install icon at the right of the address bar. That gives you a real Start menu app you can pin to the taskbar. If you prefer, run `Create Shortcut.bat` instead and paste the address when it asks. Leave the address blank there only if you want the offline local copy, which does not sync.

## Turn on sync

Your entries move between devices through one private GitHub gist.

1. On github.com go to Settings, Developer settings, Personal access tokens, Fine-grained tokens, Generate new token.
2. Give it a long expiry. Under Account permissions set **Gists** to **Read and write**. Nothing else. No repository access.
3. Copy the token. On your laptop open the planner, Settings, Sync across devices, paste the token, leave the gist id blank, press Connect. A gist id appears.
4. On the Pixel, open the planner, Settings, paste the same token and that gist id, press Connect.

The badge at the top right shows when it last synced. It pulls when you open the app, when you switch back to it, and once a minute while it is open, and it pushes a few seconds after you stop typing.

Every day, week, month, event and habit carries its own change stamp, so the two devices merge rather than overwrite. Plan on the laptop in the evening and tick habits on the phone the next morning, and both survive. The only case that loses something is editing the exact same day on both devices while offline. Then the later edit wins.

The token is stored only in the browser you pasted it into. It can touch nothing but gists.

## The check in

Opening the app runs whatever is due. The evening is the real planning session.

**After your evening hour**, 7 pm until you change it:
- mark today's habits
- score the day and write two lines
- look over the next five days on the calendar
- set tomorrow's main task and when and where you will start it
- Sunday brings the weekly review, the last day of a month brings the monthly one
- if tomorrow starts a new week or month, you plan that too, the night before

**In the morning** it reads back what you decided last night. Anything skipped is offered once more. Escape leaves it at any point.

## The tabs

**Today** One main task set large, two secondary, a loose list, a 25/5 timer, habits, the day's events, and a box to park stray thoughts.

**Week** A seven column calendar. Events on any day, each day's main task and score, open day to work in it. Below: the week's goal, three focus items, an if-then plan, the review.

**Month** A full grid with events per day. Tap a date to open it. Theme, three outcomes, review below.

**Habits** Rows are habits, columns are days of the month, tap a cell to fill it. Each row shows days hit, current run, and a flag if you missed two in a row.

## What is built into it, and why

- **One main task, chosen the night before.** Deciding while today is still fresh beats deciding at 7 am with no context, and you start the day executing instead of planning.
- **When and where you will start it.** Attaching a specific time and place to an intention is one of the most reliably replicated findings in behavioural psychology.
- **If-then plan for the week.** Same mechanism, aimed at the obstacle. Deciding the response before it arrives beats improvising while it is in front of you.
- **Estimates in sessions, and the gap.** People underestimate how long work takes, consistently. The week view shows planned against actual so the next estimate corrects itself.
- **Park it.** Interrupting thoughts keep consuming attention until they are captured somewhere trusted.
- **The day is closed.** A deliberate end stops work following you into the evening.
- **Habit cues.** A habit anchored to something you already do without thinking survives far better than one anchored to willpower.
- **Never miss twice.** One missed day does almost nothing. Two in a row is where habits die, so the grid flags that instead of shaming the streak.
- **Fresh starts.** Mondays and the first of the month are when people are most willing to change how they work, so those planning steps land the night before.
- **Small wins.** The weekly review lists the main tasks you actually finished.
- **Two minute rule.** Anything shorter than two minutes costs more to track than to do.

## Backups

Sync is not a backup, it is a copy. Settings has Export a backup, which writes a JSON file, and Restore from a backup to read one in. Export as text writes a plain markdown copy of every day. Do this every few weeks.

## Updating the app

Change `index.html`, drop the folder on Netlify again or push to the repo, then reopen the app. The service worker picks up the new version on the second open. Bump the `CACHE` name in `sw.js` if it ever seems stuck on an old copy.
