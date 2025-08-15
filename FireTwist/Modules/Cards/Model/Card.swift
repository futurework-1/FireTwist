import Foundation

struct Card: Identifiable, Equatable {
    var id = UUID()
    var isJoker = false
    
    mutating func selectJoker() {
        isJoker = true
    }
}
