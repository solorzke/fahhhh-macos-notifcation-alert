

# 📢 GCP Error Screamer (macOS)

A lightweight Hammerspoon utility that monitors Slack for specific error channels and plays the **"FAAAAAH"** meme sound to alert you of impending cloud doom.

## 🛠 Prerequisites

1. **Hammerspoon**: Install via [hammerspoon.org](https://www.hammerspoon.org/) or `brew install --cask hammerspoon`.
2. **Slack Settings**:
* Go to **Slack > Settings > Notifications**.
* Ensure "Deliver notifications via" is set to **macOS**.
* Set "Include a preview of the message" to **On** (or at least "Show name only") so the script can see the channel name in the notification title.



## 🚀 Setup

1. Clone this repo into your preferred developer directory:
```bash
git clone https://github.com/your-username/fahhhh-macos-notification-alert.git

```


2. Open your Hammerspoon configuration:
* Click the Hammerspoon icon in the menu bar > **Open Config**.


3. Copy the contents of `init.lua` from this repo into your `~/.hammerspoon/init.lua`.
4. **Grant Permissions**: macOS will prompt you for **Accessibility Permissions**. You must allow this for Hammerspoon to read window titles.

## 🔇 Features

* **Menu Bar Toggle**: Click the 📢 icon in your menu bar to mute/unmute the scream (essential for meetings).
* **Debounce**: A 5-second cooldown prevents the sound from looping if multiple notifications arrive at once.
* **Filter-Based**: Uses `hs.window.filter` for high reliability and low CPU usage.

## 🧪 Testing

To verify the sound path is correct without waiting for a server crash, run this in the **Hammerspoon Console**:

```lua
hs.sound.getByFile(os.getenv("HOME") .. "/Documents/Developer/fahhhh-macos-notifcation-alert/sound-effect.wav"):play()

```
