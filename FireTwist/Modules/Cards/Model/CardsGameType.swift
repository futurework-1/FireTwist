enum CardsGameType: Identifiable, CaseIterable {
    var id: Self { self }
    
    case level1
    case level2
    case level3
    case level4
    
    var title: String {
        switch self {
            case .level1:
                "LEVEL 1"
            case .level2:
                "LEVEL 2"
            case .level3:
                "LEVEL 3"
            case .level4:
                "LEVEL 4"
        }
    }
    
    var cardCount: Int {
        switch self {
            case .level1:
                3
            case .level2:
                4
            case .level3:
                6
            case .level4:
                7
        }
    }
}
