import SwiftUI

struct NowPlayingView: View {
    @ObservedObject var viewModel: MusicPlayerViewModel

    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            // Album Art
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(.gray.opacity(0.3))
                    .frame(width: 280, height: 280)

                Image(systemName: "music.note")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60, height: 60)
                    .foregroundColor(.secondary)
            }
            .shadow(radius: 10)

            // Song Info
            VStack(spacing: 4) {
                Text(viewModel.songTitle)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .lineLimit(1)

                Text(viewModel.artistName)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            // Progress Bar (static)
            VStack(spacing: 4) {
                Slider(value: .constant(0.3))
                HStack {
                    Text("0:45")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                    Spacer()
                    Text("3:21")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
            .padding(.horizontal)

            // Controls
            HStack(spacing: 50) {
                Button(action: viewModel.previous) {
                    Image(systemName: "backward.fill")
                        .font(.title2)
                }

                Button(action: viewModel.togglePlayPause) {
                    Image(systemName: viewModel.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                        .font(.system(size: 60))
                }

                Button(action: viewModel.skip) {
                    Image(systemName: "forward.fill")
                        .font(.title2)
                }
            }

            Spacer()
        }
        .padding()
        .backgroundBlur(radius: 40, opacity: 0.2) // ← custom blur added
        .ignoresSafeArea()
    }
}
