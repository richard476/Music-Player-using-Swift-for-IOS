import Foundation

struct Song: Identifiable, Equatable {
    let id: UUID = UUID()
    let title: String
    let artist: String
    let albumArtURL: URL?
    let audioURL: URL
}
