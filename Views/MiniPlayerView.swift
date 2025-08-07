import SwiftUI

struct MiniPlayerView: View {
    @ObservedObject var viewModel: MusicPlayerViewModel
    @Binding var showNowPlaying: Bool

    var body: some View {
        if let song = viewModel.currentSong {
            HStack {
                // Album Art Placeholder
                RoundedRectangle(cornerRadius: 5)
                    .fill(.gray.opacity(0.3))
                    .frame(width: 50, height: 50)

                // Song Info
                VStack(alignment: .leading, spacing: 2) {
                    Text(song.title)
                        .font(.headline)
                        .lineLimit(1)
                    Text(song.artist)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }

                Spacer()

                // Play/Pause Button
                Button(action: {
                    viewModel.togglePlayPause()
                }) {
                    Image(systemName: viewModel.isPlaying ? "pause.fill" : "play.fill")
                        .font(.title2)
                        .padding(.horizontal, 8)
                }
            }
            .padding()
            .backgroundBlur(radius: 20, opacity: 0.3) // ← custom blur
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(radius: 5)
            .padding(.horizontal)
            .onTapGesture {
                showNowPlaying = true
            }
        }
    }
}

