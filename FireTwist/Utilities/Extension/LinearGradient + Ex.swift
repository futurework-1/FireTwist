import SwiftUI

extension LinearGradient {
    static var defaultGradient: LinearGradient {
        LinearGradient(
            colors: [.baseRed, .baseYellow],
            startPoint: .top,
            endPoint: .bottom
        )
    }
}
