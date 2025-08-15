enum SettingsCellType: Identifiable, CaseIterable {
    var id: Self { self }
    case notifications
    case joker
    case archive
    case aboutDeveloper
    case support
    
    var title: String {
        switch self {
            case .notifications:
                "NOTIFICATIONS"
            case .joker:
                "DISABLE JOKER"
            case .archive:
                "CLEAR ARCHIVE"
            case .aboutDeveloper:
                "ABOUT THE DEVELOPER"
            case .support:
                "SUPPORT"
        }
    }
}
