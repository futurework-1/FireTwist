enum TabBarState: Identifiable, CaseIterable {
    var id: Self { self }
    
    case home
    case cards
    case settings
    
    var icon: ImageResource {
        switch self {
            case .home:
                    .Images.TabBar.home
            case .cards:
                    .Images.TabBar.cards
            case .settings:
                    .Images.TabBar.settings
        }
    }
    
    var inactiveIcon: ImageResource {
        switch self {
            case .home:
                    .Images.TabBar.homeInactive
            case .cards:
                    .Images.TabBar.cardsInactive
            case .settings:
                    .Images.TabBar.settingsInactive
        }
    }
}
