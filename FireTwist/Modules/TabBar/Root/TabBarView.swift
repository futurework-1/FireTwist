import SwiftUI

struct TabBarView: View {
    
    @State private var selection: TabBarState = .home
    @State private var isShowTabBar = true
    
    init() {
        UITabBar.appearance().isHidden = true
    }
    
    var body: some View {
        ZStack {
            TabView(selection: $selection) {
                HomeView()
                    .tag(TabBarState.home)
                
                CardsView(isShowTabBar: $isShowTabBar)
                    .tag(TabBarState.cards)
                
                SettingsView()
                    .tag(TabBarState.settings)
            }
            
            VStack {
                if isShowTabBar {
                    tabBarSelectorView
                        .transition(.scale.combined(with: .opacity))
                }
            }
            .frame(maxHeight: .infinity, alignment: .bottom)
            .animation(.smooth, value: isShowTabBar)
        }
    }
    
    private var tabBarSelectorView: some View {
        Image(.Images.TabBar.tabBar)
            .resizable()
            .scaledToFit()
            .padding(.horizontal)
            .overlay {
                HStack(spacing: 20) {
                    ForEach(TabBarState.allCases) { state in
                        Button {
                            selection = state
                        } label: {
                            Image(selection == state ? state.icon : state.inactiveIcon)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 45, height: 45)
                        }
                    }
                }
            }
    }
}
    
#Preview {
    TabBarView()
}
