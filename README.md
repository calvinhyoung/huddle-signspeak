# Huddle SignSpeak

Use your Mac in ASL. You sign a request, AI does it on your screen, and an avatar signs the answer. Test build for the IRIS 5 Hackathon. It uses the Sign-Speak API for signing input and for the avatar.

**[Download the test build (159 MB)](https://github.com/calvinhyoung/huddle-signspeak/releases/download/v5/Huddle-SignSpeak-test-build.zip)**

## What you need

1. A Mac with Apple silicon (M1 or newer), macOS 14 or newer, and a camera
2. A Sign-Speak API key that allows at least 3 realtime rooms at the same time
3. Node.js 22 or newer: https://nodejs.org
4. Claude Code 2.1.259 or newer, logged in with a Claude plan: https://claude.com/claude-code

Huddle is free. It uses your own Sign-Speak key and your own Claude plan.  

## Install

1. Open the Terminal app.
2. Paste this line and press Return. It downloads and installs Huddle:
   ```
   bash -c "$(curl -fsSL https://raw.githubusercontent.com/calvinhyoung/huddle-signspeak/main/install.sh)"
   ```
3. Paste your Sign-Speak key when it asks.
4. Allow Camera, Screen Recording and Accessibility when macOS asks. Then quit Huddle and open it again.
   The app is in your home folder: Applications, Huddle SignSpeak, dist.
   If macOS asks for your password to use the key, choose Always Allow.

No Terminal? Download the zip above, unzip it and double click "Install Huddle". macOS blocks it the first time. Click Done, then open System Settings, Privacy & Security, scroll down and click Open Anyway.

## Try it

1. Click the blue H at the top of the screen. Click Start signing.
2. Look at the camera. Sign: "How tall is a giraffe?" Lower your hands.
3. The avatar signs the answer.
4. Open an article in your browser. Click Explain, then click on the article.
5. Click Guide me and sign what you need help with.

Huddle only reads your signing while you look at the camera.  

**IMPORTANT: Huddle clicks and types on your Mac by itself. It does not ask first.**  
To stop it, sign "Stop" or move the mouse.  
For your test, close anything important, such as mail, banking or work files.  

## Privacy

Your hands and eyes are tracked on your Mac. Video goes to Sign-Speak only while you sign.  
With each request, a picture of your screen goes to Claude. Close anything private first.  
Huddle saves no video of you.  

## Remove it

Quit Huddle in its settings (bottom left). Move the folder "Huddle SignSpeak" from Applications in your home folder to the Trash.  
In Keychain Access, delete the entry ai.gohuddle.signdive.  

Contains Opensky by Saad Kamal and contributors (MIT license, see opensky/LICENSE).  
