import SwiftUI

struct SplashScreen: View {
    var body: some View {
        ZStack {
            Image(.Images.baseBackground)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            VStack(spacing: 8) {
                StrokeText("FIRE TWIST", fontSize: 80)
                    .foregroundStyle(LinearGradient.defaultGradient)
                
                Image(.Images.joker)
                    .resizable()
                    .scaledToFit()
                    .padding()
            }
        }
    }
}

#Preview {
    SplashScreen()
}
