enum CardGameStage: Equatable {
    case waiting
    case game
    case finish(isCorrect: Bool)
}
