import Foundation

protocol MusicSource {
    func play(song: Song)
    func pause()
    func skip()
    func previous()
    
    var currentSong: Song? { get }
    var playlist: [Song] { get }
}
