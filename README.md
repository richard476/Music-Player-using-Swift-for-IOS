# 🎵 iOS Music Player App

This is a SwiftUI-based music player project built for an iOS assignment. It demonstrates modern iOS development principles using **MVVM**, **Combine**, and **AVFoundation**.

---

## 📱 Features

- 🔁 **Multiple Sources**: Local files & Spotify mock
- 🎛️ **Playback Controls**: Play, pause, skip, previous
- 🧠 **Design Patterns**: MVVM architecture, Combine data flow
- 🎧 **Single Player Instance**: Managed by a singleton
- 🖼️ **Apple-style UI**: Clean interface with blur effects
- 📜 **Playlist View**: Tap any song to start playback

---

## 🎶 Included Sample Songs

The `/Audio` folder contains the following `.mp3` files:

1. Eminem - Rap God (Explicit).mp3
2. Not Like Us.mp3
3. Ruth B. - Dandelions (Lyrics).mp3

> ⚠️ **To enable audio playback**, drag the files into Xcode’s Project Navigator and ensure:
> - ✅ “Copy items if needed” is checked
> - ✅ They're added to the main app target

---

## 🚀 Running the App

### 🔧 Requirements:
- macOS with **Xcode**
- Swift 5+
- iOS Simulator or real device

### ▶️ To Run:
1. Open the `.xcodeproj` file in Xcode
2. Build and run the app (CMD + R)
3. Use the Mini Player and Now Playing screen to control music playback

---

## 📁 Project Structure

```
IOS Music Player App/
├── Audio/                  # Sample mp3s
├── Models/                 # Song model
├── ViewModels/             # MVVM logic
├── Services/               # Music sources, playback manager
├── Views/                  # SwiftUI views
├── Extensions/             # Blur view extension
├── ContentView.swift       # App shell
├── MusicPlayerApp.swift    # App entry
```

---

## 🧑‍💻 Author

Created by Richard Abishekraj M for iOS Assignment 1 — Design Patterns: Music Player Service.