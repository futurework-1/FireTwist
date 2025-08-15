import Foundation

final class CardsViewModel: ObservableObject {

    @Published private(set) var coinAmount = 0
    @Published private(set) var currentGame: CardGame?
    @Published private(set) var selectedGameType: CardsGameType?
    
    func selectGameType(_ type: CardsGameType?) {
        self.selectedGameType = type
    }
    
    func startGame() {
        guard let selectedGameType else { return }
        currentGame = CardGame(type: selectedGameType)
        currentGame?.stage = .game
    }
    
    func checkAnswer(with card: Card) {
        guard let currentGame,
              let rightCards = currentGame.cards.first(where: { $0.isJoker }) else { return }
        
        let isWinGame = rightCards == card
        
        self.currentGame?.stage = .finish(isCorrect: isWinGame ? true : false)
        
        if isWinGame {
            incrementGameScore()
        }
    }
    
    func updateCoinAmount() {
        let currentValue = UserDefaults.standard.integer(forKey: "GameScore")
        coinAmount = currentValue
    }
    
    private func incrementGameScore() {
        let currentValue = UserDefaults.standard.integer(forKey: "GameScore")
        let newValue = currentValue + 150
        
        UserDefaults.standard.set(newValue, forKey: "GameScore")
        updateCoinAmount()
    }
}
