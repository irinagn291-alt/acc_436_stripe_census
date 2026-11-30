<!-- gf-brief source=79e08f6d2a6990f7f22be1aed280c06629b435aaedfa585a5847f4b41cb4f8a1 written=2026-11-30T20:41:17+03:00 -->
# Stripe Census

## What it is

Stripe Census is a visual matching puzzle for players who enjoy spot-the-difference and memory challenges. Players identify illustrated tiger flank patterns by comparing the lean and fork of their stripes with archive prints across 108 surveys.

## Launch and onboarding

1. A fresh launch opens the “Stripe Census” home screen. The illustrated cover shows “0 / 108” and “Open survey 1”. Below it are “Daily sighting”, “Merit badges”, and the “Expeditions” grid. Each expedition starts at “0/18”.
2. Tap “Open survey 1” to open “Survey 1”, headed “Field basics”. The instructions read “Match the tiger’s flank to its archive print. Look at the lean and fork of each stripe.” The field print appears above three choices labeled “A”, “B”, and “C”.
3. Tap an archive print. A wrong choice is crossed out and “Look again at the stripe tips.” appears. A correct choice shows “First-attempt match” or “Match recorded”, followed by “Next survey” and “Replay”.

There is no separate onboarding screen, setup step, or first-launch prompt. “Daily sighting”, “Merit badges”, and all six expeditions are available immediately.

## Screens

The app uses a home screen and drill-down navigation. There are no tabs, settings screens, or app-authored alerts. Deeper screens have the standard iOS back control, which returns to the previous screen. Numeric examples below use English formatting.

### “Stripe Census”

- The entire illustrated cover is tappable. “Open survey 1” opens the first survey on a fresh install. The number updates to the current campaign survey, and the cover counter shows the number filed out of 108.
- “Daily sighting” opens the current daily puzzle.
- “Merit badges” opens badge progress.
- Under “Expeditions”, six tappable cards show an index from “01” to “06”, a filed count out of 18, and an expedition name. Each opens its survey grid.

| Card | Expedition | Surveys |
|---|---|---|
| “01” | “Field basics” | 1–18 |
| “02” | “Reflected tracks” | 19–36 |
| “03” | “Broken reeds” | 37–54 |
| “04” | “Night exposure” | 55–72 |
| “05” | “From memory” | 73–90 |
| “06” | “Expert transect” | 91–108 |

### “Expeditions”

The navigation title is “Expeditions”. The large heading is the selected expedition’s name. Its grid shows 18 tappable stripe thumbnails labeled by survey number, such as “Survey 1” or “Survey 73”. An open circle indicates an unfiled survey, a circled check indicates a filed survey, and a filled seal indicates a recorded first-attempt match. Tap any survey to make it the current campaign survey and open it. Back returns to “Stripe Census”.

### “Survey 1” through “Survey 108”

The navigation title uses the current survey number and the large heading names its expedition. Instructions depend on the puzzle:

- “Match the tiger’s flank to its archive print. Look at the lean and fork of each stripe.” appears when the print is neither mirrored nor cropped and the survey has no memory step.
- “The field print is mirrored.” appears when the field print is flipped left to right.
- “Compare stripes 1–3 from the left of each archive print.” is one example of the cropped-print instruction. The displayed range can be “1–3”, “2–4”, “3–5”, or “4–6”.
- “Study the print, then cover it to reveal the samples.” appears on memory surveys. Tap “Cover field print” to hide the print and reveal the choices.
- “Night exposure” shows the field print in grayscale and the archive prints in colour. “Expert transect” also uses grayscale and can combine mirroring, cropping, and memory steps.

The field image has the accessibility label “Field print”. Archive choice buttons are visibly labeled “A”, “B”, “C”, and, outside “Field basics”, “D”. Their accessibility labels are “Archive print 1” through “Archive print 4”. Tap a choice to submit it. A wrong choice is crossed out and disabled, and the screen shows “Look again at the stripe tips.” A correct choice is checked and files the survey. The result reads “First-attempt match” if there were no wrong choices in that run or “Match recorded” otherwise. On memory surveys the field print returns when the match is filed.

- “Next survey” appears after a correct campaign match, except on “Survey 108”. It opens the next survey on the same screen, including across expedition boundaries.
- “Replay” appears after a correct match. It starts a fresh attempt at the same survey.
- Back returns to the expedition grid or to “Stripe Census”, depending on where the survey was opened.

### “Daily sighting”

The navigation title is “Daily sighting” and the large heading names the expedition the puzzle comes from. The screen adds “Identify on your first attempt for the daily badge.” It uses the same field print, choice labels, instructions, feedback, and “Cover field print” control as the corresponding campaign survey.

A correct first attempt records the day toward “Identify seven daily sightings” and displays “Daily badge earned”. If the day’s puzzle was answered incorrectly before the correct match, it displays “Sighting filed. A new badge challenge opens tomorrow.” “Replay” restarts that day’s puzzle. Back returns to “Stripe Census”.

### “Merit badges”

The navigation title is “Stripe Census” and the large heading is “Merit badges”. Each row shows an outlined or filled seal and a progress count. The rows are read-only. Back returns to the home screen.

| Badge label | Starting count | What counts |
|---|---|---|
| “First identification” | “0 / 1” | File one campaign survey. |
| “Make 18 first-attempt matches” | “0 / 18” | Match 18 distinct campaign surveys without a wrong choice in the successful run. |
| “File a print in all six expeditions” | “0 / 6” | File at least one campaign survey in each expedition. |
| “Identify seven daily sightings” | “0 / 7” | Match the “Daily sighting” on the first attempt on seven distinct days. |
| “File all 108 surveys” | “0 / 108” | File every campaign survey. |

### Localized screen copy

English, US English, and UK English use the same wording. The Arabic and Traditional Chinese UI use the strings below. In the quoted number examples, the number changes with the survey, stripe range, or choice. The visible choice letters stay “A”, “B”, “C”, and “D”.

| English | Arabic | Traditional Chinese |
|---|---|---|
| “Stripe Census” | “سجلّ خطوط النمور” | “虎紋調查” |
| “Open survey 1” | “افتح المسح 1” | “開啟調查 1” |
| “Daily sighting” | “رصد اليوم” | “每日觀察” |
| “Merit badges” | “شارات الاستحقاق” | “成就徽章” |
| “Expeditions” | “البعثات” | “調查隊” |
| “Field basics” | “أساسيات المسح” | “野外入門” |
| “Reflected tracks” | “آثار منعكسة” | “鏡像蹤跡” |
| “Broken reeds” | “قصب متكسّر” | “斷葦之間” |
| “Night exposure” | “تعريض ليلي” | “夜間曝光” |
| “From memory” | “من الذاكرة” | “記憶辨紋” |
| “Expert transect” | “مسار الخبير” | “專家樣線” |
| “Survey 1” | “المسح 1” | “調查 1” |
| “Match the tiger’s flank to its archive print. Look at the lean and fork of each stripe.” | “طابق خطوط جانب النمر مع إحدى عينات الأرشيف. لاحظ ميل كل خط وتفرّعه.” | “比對老虎側腹與檔案中的紋樣。留意每道虎紋的傾斜方向和分岔。” |
| “Field print” | “عيّنة ميدانية” | “野外紋樣” |
| “Archive print 1” | “عيّنة الأرشيف 1” | “檔案紋樣 1” |
| “The field print is mirrored.” | “العيّنة الميدانية معكوسة كالمرآة.” | “野外紋樣已左右鏡像翻轉。” |
| “Compare stripes 1–3 from the left of each archive print.” | “قارن الخطوط من 1 إلى 3 بدءًا من يسار كل عيّنة أرشيفية.” | “從每份檔案紋樣的左邊數，比對第 1 至 3 道條紋。” |
| “Study the print, then cover it to reveal the samples.” | “احفظ العيّنة ثم غطّها لتظهر الخيارات.” | “記住紋樣，再蓋起來查看選項。” |
| “Cover field print” | “غطِّ العيّنة” | “蓋起野外紋樣” |
| “Look again at the stripe tips.” | “ألقِ نظرة أخرى على أطراف الخطوط.” | “再看看條紋的末端。” |
| “First-attempt match” | “تطابق من أول محاولة” | “一次辨識成功” |
| “Match recorded” | “تم تسجيل التطابق” | “已記錄配對” |
| “Next survey” | “المسح التالي” | “下一次調查” |
| “Replay” | “إعادة اللعب” | “重新挑戰” |
| “Identify on your first attempt for the daily badge.” | “حدّد العيّنة من المحاولة الأولى لكسب شارة اليوم.” | “第一次就認對，即可獲得每日徽章。” |
| “Daily badge earned” | “حصلت على شارة اليوم” | “已獲得每日徽章” |
| “Sighting filed. A new badge challenge opens tomorrow.” | “تم تسجيل الرصد. يتاح تحدٍّ جديد للشارة غدًا.” | “已記錄本次觀察。明天可挑戰新徽章。” |
| “First identification” | “أول تطابق” | “首次辨識” |
| “Make 18 first-attempt matches” | “طابق 18 عينة من المحاولة الأولى” | “首次即配對成功 18 次” |
| “File a print in all six expeditions” | “سجّل عينة في كل بعثة من البعثات الست” | “在六個調查隊各記錄一份紋樣” |
| “Identify seven daily sightings” | “أكمل سبعة تحديات رصد يومية” | “完成七天的每日觀察” |
| “File all 108 surveys” | “أنجز جميع المسوح الـ108” | “完成全部 108 次調查” |

## Features

- 108 tiger stripe surveys across six “Expeditions”, with 18 directly selectable surveys per expedition.
- “Field basics” with three archive choices and four choices in the later expeditions.
- Mirrored prints in “Reflected tracks”, cropped stripe ranges in “Broken reeds”, grayscale field prints in “Night exposure”, hidden-print matching in “From memory”, and combined conditions in “Expert transect”.
- “Daily sighting” with a date-based puzzle and first-attempt badge credit.
- “Merit badges” for filing surveys, matching on the first attempt, covering all six expeditions, and earning daily credit.
- “Next survey”, “Replay”, saved progress, and completion indicators on survey tiles and expedition cards.

## Behaviours that can look like bugs

- **No choices on a memory survey.** Tap “Cover field print” after studying the image. The field print disappears and the archive choices appear. The print returns when the match is filed.
- **A choice stops responding after a miss.** “Look again at the stripe tips.” indicates that the crossed-out choice is disabled for this attempt. Try a remaining choice.
- **All choices stop responding after a match.** “First-attempt match” or “Match recorded” marks the end of the attempt. Tap “Replay” to start again, “Next survey” to continue where available, or go back.
- **“Next survey” is missing.** It only appears after a correct campaign match, and it is absent on “Survey 108” and “Daily sighting”. Use “Replay” or go back to pick another survey.
- **“Replay” clears the current attempt.** It clears wrong choices and restores the study step where applicable. Filed surveys and earned first-attempt credit stay recorded. A campaign survey first filed after a miss can earn first-attempt credit on a clean replay.
- **“Replay” cannot recover a missed daily badge.** The puzzle can be replayed and a clean replay can say “First-attempt match”, but after any wrong choice that day, the daily result still says “Sighting filed. A new badge challenge opens tomorrow.” Open “Daily sighting” on a new day for another chance. Each day counts once, and the seven days need not be consecutive.
- **The same daily puzzle opens again.** “Daily sighting” resumes the same day’s attempt, including a filed result, until the date changes. Open it after the date changes to start the new puzzle.
- **A previous unfinished campaign attempt resets after choosing a different survey.** There is one current campaign attempt. Reopen that same survey from “Open survey 1” or its current-number equivalent to resume it. Choosing another survey or tapping “Next survey” replaces the attempt while keeping recorded completions.
- **Progress starts at zero even though every survey is visible.** “0 / 108”, each “0/18”, and the zero counts in “Merit badges” track what the player has filed or earned. The survey grids are already populated. File a correct match to start filling the counters.

## Starter content and resume

All 108 illustrated surveys and all five badge goals are built in. A fresh install has no pre-filed surveys, earned badges, or seeded player progress.

After a cold relaunch, the app opens to “Stripe Census”. Tap the cover’s “Open survey” button with the current survey number to resume the campaign attempt, including crossed-out choices, the memory study state, or the filed result. “Daily sighting” separately resumes that day’s attempt. Filed surveys, first-attempt matches, and earned daily credit persist between launches.

## Permissions

None.

## Absent

Login or accounts, in-app purchases, ads, analytics, user-generated content, an account deletion flow, and an App Tracking Transparency prompt are all absent.

## Data and support

Survey progress, current attempts, and badge credit stay on the device. The app works offline and has no in-app sync, “Contact”, or “Support” control.

## Scanning and health

None. The app uses illustrated stripe patterns and has no barcode or QR scanning, health or medical information, product-health information, or citations.

## Platform

- iPhone and iPad. Minimum iOS or iPadOS 17.0.
- The app declares portrait, upside-down portrait, and both landscape orientations. Rotation availability follows the device. On wider layouts, the home cover and expedition controls can appear side by side. At accessibility text sizes they stack.
- The interface is available in English, US English, UK English, Arabic for Saudi Arabia, and Traditional Chinese. Arabic uses right-to-left layout while the stripe comparison still refers to the left edge of each print. The Home Screen app name is “Stripe Census”.
- The same surveys and features are available across regions. “Daily sighting” is chosen by the calendar date in UTC.

## Category

Education.
