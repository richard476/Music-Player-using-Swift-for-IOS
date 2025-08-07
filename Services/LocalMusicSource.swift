func loadSongs() {
    guard let url1 = Bundle.main.url(forResource: "Eminem - Rap God (Explicit)", withExtension: "mp3"),
          let url2 = Bundle.main.url(forResource: "Not Like Us", withExtension: "mp3"),
          let url3 = Bundle.main.url(forResource: "Ruth B. - Dandelions (Lyrics)", withExtension: "mp3") else {
        print("❌ Failed to load one or more songs")
        return
    }

    playlist = [
        Song(title: "Rap God", artist: "Eminem", albumArtURL: nil, audioURL: url1),
        Song(title: "Not Like Us", artist: "Kendrick Lamar", albumArtURL: nil, audioURL: url2),
        Song(title: "Dandelions", artist: "Ruth B.", albumArtURL: nil, audioURL: url3)
    ]
}

