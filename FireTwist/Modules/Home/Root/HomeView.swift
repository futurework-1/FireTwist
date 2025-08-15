import SwiftUI

struct HomeView: View {
    
    var body: some View {
        ZStack {
            Image(.Images.baseBackground)
                .baseExpand()
            
            VStack {
                navigationSection
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .padding(.horizontal, 35)
        }
    }
    
    private var navigationSection: some View {
        HStack {
            StrokeText("FIRE WHEEL", fontSize: 45)
                .frame(maxWidth: .infinity, alignment: .leading)
                
            Button {
                //
            } label: {
                Image(.Images.Buttons.history)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 45, height: 45)
            }
        }
    }
}
