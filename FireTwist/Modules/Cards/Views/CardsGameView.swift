import SwiftUI

struct CardsGameView: View {
    
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: CardsViewModel
    
    @State private var selectedCard: Card?
    @State private var isRevealing = false
    @State private var flippedCardID: Card.ID?
    
    var columns: Int {
        switch viewModel.selectedGameType {
            case .level1: 1
            case .level2, .level3: 2
            case .level4: 3
            default: 1
        }
    }
    
    var body: some View {
        ZStack {
            Image(.Images.baseBackground)
                .baseExpand()
            
            VStack(spacing: 20) {
                navigationSection
                
                switch viewModel.currentGame?.stage {
                    case .waiting:
                        EmptyView()
                    case .game:
                        gameSection
                    case .finish(let isCorrect):
                        finishSection(isResultCorrect: isCorrect)
                    default:
                        EmptyView()
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .padding(.horizontal, 35)
            .animation(.default, value: viewModel.currentGame?.stage)
        }
        .navigationBarBackButtonHidden()
        .onAppear {
            viewModel.startGame()
        }
    }
    
    private var gameSection: some View {
        VStack {
            ScrollView(showsIndicators: false) {
                cardsSection
            }
            
            chooseButton
        }
        .frame(maxHeight: .infinity)
        .disabled(isRevealing)
    }
    
    private func finishSection(isResultCorrect: Bool) -> some View {
        VStack(spacing: 0) {
            Image(.Images.dashboard)
                .resizable()
                .scaledToFit()
                .overlay {
                    ZStack {
                        Image(.Images.joker)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 210, height: 210)
                            .offset(y: -200)
                        
                        RoundedOctagonSpeechBubble()
                            .frame(width: 190, height: 120)
                            .foregroundStyle(.white)
                            .overlay {
                                Text(isResultCorrect ?
                                     "WOW! Didn’t see that\ncoming!" :
                                        "Oops... wrong card,\nwrong day!")
                                .font(.anton(with: 15))
                                .foregroundStyle(.black)
                                .multilineTextAlignment(.center)
                            }
                            .offset(y: -80)
                        
                        VStack(spacing: 0) {
                            Text(viewModel.selectedGameType?.title ?? "")
                                .font(.anton(with: 25))
                                .foregroundStyle(.white)
                            
                            HStack(spacing: 5) {
                                Text(isResultCorrect ? "+ 150" : "0")
                                    .font(.anton(with: 45))
                                    .foregroundStyle(.white)
                                
                                Image(.Images.Cards.coin)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 44, height: 44)
                            }
                            
                            HStack(spacing: 10) {
                                Button {
                                    selectedCard = nil
                                    flippedCardID = nil
                                    isRevealing = false
                                    viewModel.startGame()
                                } label: {
                                    Image(.Images.Buttons.retry)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 65, height: 65)
                                }
                                
                                Button { dismiss() } label: {
                                    Image(.Images.Buttons.exit)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 65, height: 65)
                                }
                            }
                        }
                        .offset(y: 45)
                    }
                }
        }
        .frame(maxHeight: .infinity)
    }
    
    private var navigationSection: some View {
        HStack {
            Text(viewModel.selectedGameType?.title ?? "")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.anton(with: 25))
                .foregroundStyle(.white)
            
            Button { dismiss() } label: {
                Image(.Images.Buttons.exit)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 45, height: 45)
            }
        }
    }
    
    @ViewBuilder
    private var cardsSection: some View {
        let cards = viewModel.currentGame?.cards ?? []
        
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: max(columns, 1)),
                  spacing: 12) {
            
            ForEach(Array(cards.enumerated()), id: \.offset) { _, card in
                Button {
                    guard !isRevealing else { return }
                    selectedCard = card
                } label: {
                    FlippableCard(
                        front: Image(.Images.Cards.frontCard),
                        back: card.isJoker
                        ? Image(.Images.Cards.jokerCard)
                        : Image(.Images.Cards.wrongCard),
                        isFlipped: flippedCardID == card.id
                    )
                    .frame(maxWidth: 200, maxHeight: 200)
                    .overlay {
                        if selectedCard == card && flippedCardID != card.id {
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(.white, lineWidth: 1)
                        }
                    }
                }
                .buttonStyle(.plain)
            }
        }
    }
    
    private var chooseButton: some View {
        Button {
            guard let selectedCard, !isRevealing else { return }
            isRevealing = true
            flippedCardID = selectedCard.id
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                viewModel.checkAnswer(with: selectedCard)
            }
        } label: {
            Image(selectedCard == nil ? .Images.Buttons.chooseInactive : .Images.Buttons.choose)
                .resizable()
                .scaledToFit()
                .frame(width: 178, height: 53)
        }
        .disabled(selectedCard == nil || isRevealing)
    }
}

#Preview {
    var viewModel = CardsViewModel()
    viewModel.selectGameType(.level1)
    viewModel.startGame()
    return CardsGameView(viewModel: viewModel)
}
