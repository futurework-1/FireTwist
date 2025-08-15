import SwiftUI

struct SettingsCellView: View {
    
    let type: SettingsCellType
    
    @Binding var isNotificationEnable: Bool
    @Binding var isJokerEnable: Bool
    @Binding var isArchiveDidClear: Bool
    
    let action: () -> Void
    
    var body: some View {
        HStack {
            Text(type.title)
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.anton(with: 20))
                .foregroundStyle(.white)
            
            if type == .notifications {
                Toggle(isOn: $isNotificationEnable) {}
            }
            
            if type == .joker {
                Toggle(isOn: $isJokerEnable) {}
            }
            
            if type == .archive,
               isArchiveDidClear {
                StrokeText("CLEAR", fontSize: 20, mainColor: .baseLightRed, backColor: .white)
                    .onAppear {
                        hideArchive()
                    }
            }
        }
        .padding(.horizontal, 15)
        .frame(height: 60)
        .frame(maxWidth: .infinity)
        .background(.baseBrown)
        .animation(.smooth, value: isArchiveDidClear)
        .overlay(alignment: .bottom) {
            if type != .support {
                Rectangle()
                    .frame(height: 1)
                    .foregroundStyle(.white.opacity(0.1))
            }
        }
        .onTapGesture {
            guard type == .archive || type == .aboutDeveloper || type == .support else { return }
            action()
        }
    }
    
    private func hideArchive() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            isArchiveDidClear = false
        }
    }
}
