# Mission: test a jobs app with its sample accounts

Read AGENT_BRIEF.md first: its tools, rules, checks and report format apply.
Where this file differs, this file wins.

## The app
A jobs app in Arabic and English, for students, job seekers and employers. This build
has no server on purpose: it answers from sample data kept on the phone. Opening
screens can take a few seconds while it finds that out. Data not being saved on a
server, and sign-in codes shown on screen instead of arriving by text, are expected.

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

Budget: about 40 actions. Write the report in English, quoting Arabic text as it appears.
