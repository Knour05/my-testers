# Mission: test a jobs app with its sample accounts

Read AGENT_BRIEF.md first: its tools, rules, checks and report format apply.
Where this file differs, this file wins.

## The app
A jobs app in Arabic and English, for students, job seekers and employers. This build
has no server on purpose: it answers from sample data kept on the phone. Opening
screens can take a few seconds while it finds that out. Data not being saved on a
server, and sign-in codes shown on screen instead of arriving by text, are expected.

## Re-check list (do this first, in order)
For each item, take a screenshot and write what you see under a heading "Re-check"
in report.md: the item number, the screenshot numbers, and fixed / not fixed / not reached.
Judge only from the screenshot: zoom in on it before answering.

1. Welcome screen: tap "جرّب حساب تجريبي" once, wait 2 seconds, take a screenshot
   without scrolling. Is the list of demo accounts in view?
2. Demo sign-up as a job seeker: open the country code list and quote how Syria's code
   reads from left to right. On the code screen, quote the phone number the same way.
3. In a job seeker demo account, open a job that shows a salary range. Is the large
   figure whole and on one line?
4. Tap apply. Quote the phone number in the summary card from left to right.
5. In the same sheet, tap العربية, take a screenshot, then tap English and take another.
   Each time say which option has the white highlight behind it, which has the darker
   text, and quote the line under the toggle word for word.
6. In the settings of the profile screen, change the theme and the text size. Does the
   white highlight sit behind the option you chose? Set both back afterwards.
7. (Android) Demo sign-up, after tapping the button that sends the code: take a screenshot
   with the keyboard up. Is the whole code box, and the button below it, in view above
   the keyboard, without pressing Back?
8. In a job seeker demo account, tap the demo bar's switch button and choose the employer
   account. Where do you land: the employer dashboard, or the welcome screen? Then switch
   back the same way.
9. In a job seeker demo account, scroll the job list to its very end, and open the
   applications tab and scroll that to its end. Is the last card fully clear of the dark
   demo bar at the bottom?
10. On the second step of the sign-up, quote the sentence about PDF and Word under the
    heading about a ready resume, exactly as it appears, and say where its comma and
    full stop sit.
11. On every screen the screen tool prints an "accessibility check" line. Copy it for
    screens 1, 2, 3 and the job list: how many controls are under the size limit, and how
    many text boxes have no name?

Then continue with your goal below.

## Your goal (replaces the goal in personas.json)
1. Get through the first screens. Note whether the app starts in your phone's language;
   if not, switch it to Arabic.
2. Open the **demo sign-up** or a **demo account** from the welcome / sign-in screen.
   Use only the sample phone numbers the app fills in. Never type a real phone number
   or e-mail.
3. As a job seeker: browse jobs, search, open one job, apply to it, then find your
   application.
4. If actions remain, leave and look at the employer demo account.

## Look closely at
- Right-to-left layout: mirrored arrows, icons, alignment, order of tabs and steps.
- Arabic text: cut or overlapping text, English left untranslated, numbers, dates and
  phone numbers that read the wrong way round.
- Buttons hidden by the keyboard, the notch or the home bar.

Budget: about 55 actions. Write the report in English, quoting Arabic text as it appears.
