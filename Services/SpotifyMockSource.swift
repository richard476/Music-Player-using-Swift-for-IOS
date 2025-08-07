import Foundation
import AVFoundation

class SpotifyMockSource: MusicSource {
    private var player: AVPlayer?
    private(set) var playlist: [Song] = []
    private(set) var currentSong: Song?

    init() {
        fetchMockSongs()
    }

    private func fetchMockSongs() {
        // Fake API response
        playlist = [
            Song(
                title: "Chillwave Dreams",
                artist: "Spotify Mock",
                albumArtURL: URL(string: "https://via.placeholder.com/150"),
                audioURL: Bundle.main.url(forResource: "song3", withExtension: "mp3")!
            ),
            Song(
                title: "Lo-Fi Mocking",
                artist: "Spotify Fake",
                albumArtURL: URL(string: "https://via.placeholder.com/150"),
                audioURL: Bundle.main.url(forResource: "song4", withExtension: "mp3")!
            )
        ]
    }

    func play(song: Song) {
        currentSong = song
        player = AVPlayer(url: song.audioURL)
        player?.play()
    }

    func pause() {
        player?.pause()
    }

    func skip() {
        if let index = playlist.firstIndex(of: currentSong!), index + 1 < playlist.count {
            play(song: playlist[index + 1])
        }
    }

    func previous() {
        if let index = playlist.firstIndex(of: currentSong!), index > 0 {
            play(song: playlist[index - 1])
        }
    }
}
