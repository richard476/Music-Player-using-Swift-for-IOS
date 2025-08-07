import Foundation
import Combine

class PlaybackManager: ObservableObject {
    static let shared = PlaybackManager()

    @Published var isPlaying: Bool = false
    @Published var currentSong: Song? = nil
    @Published var queue: [Song] = []
    
    private var musicSource: MusicSource? = nil
    
    private init() {
        // Choose a default source (you can later switch dynamically)
        let localSource = LocalMusicSource()
        localSource.loadSongs()
        self.musicSource = localSource
        self.queue = localSource.playlist
    }

    func play(song: Song) {
        musicSource?.play(song: song)
        currentSong = song
        isPlaying = true
    }

    func pause() {
        musicSource?.pause()
        isPlaying = false
    }

    func togglePlayPause() {
        if isPlaying {
            pause()
        } else if let current = currentSong {
            play(song: current)
        }
    }

    func skip() {
        musicSource?.skip()
        currentSong = musicSource?.currentSong
    }

    func previous() {
        musicSource?.previous()
        currentSong = musicSource?.currentSong
    }

    func setMusicSource(_ source: MusicSource) {
        self.musicSource = source
        self.queue = source.playlist
        self.currentSong = nil
        self.isPlaying = false
    }
}
