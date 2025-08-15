import SwiftUI

struct SettingsView: View {
    
    @AppStorage("isNotificationEnableStorage") private var isNotificationEnableStorage = false
    @AppStorage("isJokerEnableStorage") private var isJokerEnableStorage = false
    
    @State private var isNotificationEnable = false
    @State private var isJokerEnable = false
    @State var isArchiveDidClear = false
    
    var body: some View {
        ZStack {
            Image(.Images.baseBackground)
                .baseExpand()
            
            VStack(spacing: 35) {
                navigationSection
                settingsSection
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .padding(.horizontal, 35)
        }
    }
    
    private var navigationSection: some View {
        StrokeText("SETTINGS", fontSize: 45)
    }
    
    private var settingsSection: some View {
        VStack(spacing: 0) {
            ForEach(SettingsCellType.allCases) { type in
                SettingsCellView(
                    type: type,
                    isNotificationEnable: $isNotificationEnable,
                    isJokerEnable: $isJokerEnable,
                    isArchiveDidClear: $isArchiveDidClear) {
                        handleAction(with: type)
                    }
            }
        }
        .cornerRadius(18)
    }
    
    #warning("добавить обработчик доков")
    private func handleAction(with type: SettingsCellType) {
        switch type {
            case .archive:
                isArchiveDidClear = true
            case .aboutDeveloper:
                print("")
            case .support:
                print("")
            default:
                break
        }
    }
}

#Preview {
    SettingsView()
}

