import SwiftUI

struct CardGame: Equatable {
    var type: CardsGameType
    var cards: [Card]
    var stage: CardGameStage = .waiting
    
    init(type: CardsGameType) {
        self.type = type
        self.cards = (0..<type.cardCount).map { _ in Card() } 
        
        if let i = cards.indices.randomElement() {
            cards[i].selectJoker()
        }
    }
}
