import SwiftUI

struct CardsGameTypeView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @ObservedObject var viewModel: CardsViewModel
    
    @State private var isShowGameView = false
    
    var body: some View {
        ZStack {
            Image(.Images.baseBackground)
                .baseExpand()
            
            VStack(spacing: 20) {
                navigationSection
                dashboardImage
                    .overlay {
                        gameTypeSection
                    }
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .padding(.horizontal, 35)
            
            NavigationLink(isActive: $isShowGameView) {
                CardsGameView(viewModel: viewModel)
            } label: {
                EmptyView()
            }
        }
        .navigationBarBackButtonHidden()
        .onAppear {
            viewModel.selectGameType(nil)
        }
        .onChange(of: viewModel.selectedGameType) { gameType in
            guard gameType != nil else { return }
            isShowGameView.toggle()
        }
    }
    
    private var navigationSection: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(.Images.Buttons.back)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 45, height: 45)
            }
            
            HStack(spacing: 8) {
                Text(viewModel.coinAmount.formatted())
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .font(.anton(with: 45))
                    .foregroundStyle(.white)
                
                Image(.Images.Cards.coin)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 44, height: 44)
            }
        }
    }
    
    private var dashboardImage: some View {
        Image(.Images.dashboard)
            .resizable()
            .scaledToFit()
    }
    
    private var gameTypeSection: some View {
        VStack(spacing: 5) {
            ForEach(CardsGameType.allCases) { gameType in
                Button {
                    viewModel.selectGameType(gameType)
                } label: {
                    Image(.Images.Buttons.placeholder)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 178, height: 45)
                        .overlay {
                            Text(gameType.title)
                                .font(.anton(with: 25))
                                .foregroundStyle(.white)
                        }
                }
            }
        }
        .padding(.top, 40)
    }
}

#Preview {
    NavigationView {
        CardsGameTypeView(viewModel: CardsViewModel())
    }
}
