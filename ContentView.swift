import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = MusicPlayerViewModel() // 👈 ViewModel
    @State private var showNowPlaying = false // 👈 Controls sheet presentation

    var body: some View {
        ZStack {
            VStack {
                Spacer()

                // Mini player at the bottom
                MiniPlayerView(viewModel: viewModel, showNowPlaying: $showNowPlaying)
            }
        }
        // Fullscreen Now Playing modal
        .sheet(isPresented: $showNowPlaying) {
            NowPlayingView(viewModel: viewModel)
        }
    }
}
