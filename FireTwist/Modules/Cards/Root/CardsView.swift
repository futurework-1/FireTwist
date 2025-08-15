import SwiftUI

struct CardsView: View {
    
    @StateObject private var viewModel = CardsViewModel()
    
    @Binding var isShowTabBar: Bool
    
    @State private var isShowGameTypeView = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Image(.Images.baseBackground)
                    .baseExpand()
                
                VStack(spacing: 20) {
                    navigationSection
                    coinAmountSection
                    titleSection
                    imageSection
                    playButton
                }
                .frame(maxHeight: .infinity, alignment: .top)
                .padding(.horizontal, 35)
                
                NavigationLink(isActive: $isShowGameTypeView) {
                    CardsGameTypeView(viewModel: viewModel)
                } label: {
                    EmptyView()
                }
            }
            .animation(.default, value: viewModel.coinAmount)
            .onAppear {
                viewModel.updateCoinAmount()
                isShowTabBar = true
            }
        }
        .navigationViewStyle(.stack)
    }
    
    private var navigationSection: some View {
        StrokeText("JOKER FLIP", fontSize: 45)
    }
    
    private var coinAmountSection: some View {
        HStack(spacing: 8) {
            Text(viewModel.coinAmount.formatted())
                .font(.anton(with: 45))
                .foregroundStyle(.white)
            
            Image(.Images.Cards.coin)
                .resizable()
                .scaledToFit()
                .frame(width: 44, height: 44)
        }
    }
    
    private var titleSection: some View {
        Text("FIND THE JOKER")
            .font(.anton(with: 25))
            .foregroundStyle(.white)
    }
    
    private var imageSection: some View {
        Image(.Images.Cards.main)
            .resizable()
            .scaledToFit()
    }
    
    private var playButton: some View {
        Button {
            isShowTabBar = false
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                isShowGameTypeView.toggle()
            }
        } label: {
            Image(.Images.Buttons.play)
                .resizable()
                .scaledToFit()
                .frame(width: 178, height: 53)
        }
    }
}

#Preview {
    NavigationView {
        CardsView(isShowTabBar: .constant(false))
    }
}
