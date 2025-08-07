import SwiftUI

struct PlaylistView: View {
    @ObservedObject var viewModel: MusicPlayerViewModel

    var body: some View {
        List {
            ForEach(viewModel.playlist) { song in
                HStack {
                    VStack(alignment: .leading) {
                        Text(song.title)
                            .font(.headline)
                        Text(song.artist)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }

                    Spacer()

                    // Playing indicator
                    if song == viewModel.currentSong {
                        Image(systemName: viewModel.isPlaying ? "speaker.wave.2.fill" : "pause")
                            .foregroundColor(.blue)
                    }
                }
                .contentShape(Rectangle()) // so whole row is tappable
                .onTapGesture {
                    viewModel.play(song: song)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Up Next")
    }
}
