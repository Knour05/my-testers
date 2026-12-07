# Mission: re-check Android fixes in a jobs app with its sample accounts

Read AGENT_BRIEF.md first: its tools, rules, checks and report format apply.
Where this file differs, this file wins.

## The app
A jobs app in Arabic and English, for students, job seekers and employers. This build
has no server on purpose: it answers from sample data kept on the phone. Opening
screens can take a few seconds while it finds that out. Data not being saved on a
server, and sign-in codes shown on screen instead of arriving by text, are expected.
A message saying something is not available in the demo is expected too.

## Check list (do this first, in order)
For each item, take a screenshot and write what you see under a heading "Re-check"
in report.md: the item number, the screenshot numbers, and works / broken / not reached.
Judge only from the screenshot. Use only the sample numbers the app fills in.

1. First screen, before touching anything. Note your phone's language, the language the
   app shows, and the direction: if the app shows Arabic, text and arrows must run
   right to left. If it shows English, left to right.
2. Switch the language with the button at the top. The app may restart. Does the whole
   screen now run in the right direction for that language? Switch back and check again.
3. Press the Android Back button on the welcome screen with the demo account list open:
   it should close the list. Press Back again: it should leave the app. Open it again.
4. Start the demo sign-up as a job seeker. Open the country code list: how does Syria's
   code read from left to right?
5. Tap Send code without ticking the box. Is a message shown, and can you read it all?
6. Get to the code screen with the keyboard up. Is the code box in view? Type a wrong
   code. Can you see the error message, on top of the screen?
7. Enter the right code, reach step 2, and tap Continue with the fields empty. Does the
   screen show you what is missing? Fill the name and place, go to step 3, choose a
   bachelor's degree and tap Continue straight away. Is the missing field brought into
   view with a message?
8. On step 3 or 2, tap Exit in the demo sign-up banner. Do you land on the welcome
   screen?
9. Enter a job seeker demo account. Open a job, tap apply, tap into a text box in the
   sheet. With the keyboard up, can you still see the box you are typing in and reach
   the send button by scrolling?
10. Tap the search box in the job list. Do the tab bar and dark demo bar get out of the
    keyboard's way, and come back when it closes?
11. On the profile screen, tap to add or change the photo. Does the phone's photo picker
    open? (Having no photos to pick is fine.)
12. Switch to the employer demo account. Is the whole dark demo bar on screen,
    including its Leave button?
13. Switch to the career office demo account (a university), open its Events tab, open an
    event and its check-in screen, and tap the camera scan button. Refuse the camera
    permission. Is there a message?

Then use any actions left to explore: look for crashes, dead buttons, anything hidden
by the keyboard, and Arabic numbers that read the wrong way round.

## Your goal (replaces the goal in personas.json)
Do the check list. Never type a real phone number or e-mail.

Budget: about 65 actions. Write the report in English, quoting Arabic text as it appears.
