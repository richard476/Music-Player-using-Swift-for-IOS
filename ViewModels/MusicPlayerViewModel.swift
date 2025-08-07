import Foundation
import Combine

class MusicPlayerViewModel: ObservableObject {
    // Injected manager
    private let playbackManager = PlaybackManager.shared
    private var cancellables = Set<AnyCancellable>()
    
    // Published UI properties
    @Published var songTitle: String = ""
    @Published var artistName: String = ""
    @Published var isPlaying: Bool = false
    @Published var playlist: [Song] = []
    @Published var currentSong: Song? = nil

    init() {
        observeManager()
    }

    private func observeManager() {
        playbackManager.$currentSong
            .sink { [weak self] song in
                self?.currentSong = song
                self?.songTitle = song?.title ?? "No song"
                self?.artistName = song?.artist ?? "Unknown Artist"
            }
            .store(in: &cancellables)

        playbackManager.$isPlaying
            .assign(to: &$isPlaying)

        playbackManager.$queue
            .assign(to: &$playlist)
    }

    // Actions
    func play(song: Song) {
        playbackManager.play(song: song)
    }

    func pause() {
        playbackManager.pause()
    }

    func togglePlayPause() {
        playbackManager.togglePlayPause()
    }

    func skip() {
        playbackManager.skip()
    }

    func previous() {
        playbackManager.previous()
    }
}
