import SwiftUI

struct FlippableCard: View {
    let front: Image
    let back: Image
    let isFlipped: Bool
    var brightenBack: Bool = false
    
    @State private var isShowBack = false

    var body: some View {
        ZStack {
            front
                .resizable()
                .scaledToFit()
                .opacity(isFlipped ? 0 : 1)
                .rotation3DEffect(.degrees(isFlipped ? 180 : 0),
                                  axis: (x: 0, y: 1, z: 0),
                                  perspective: 0.002)
            
            back
                .resizable()
                .scaledToFit()
                .opacity(isFlipped ? 1 : 0)
                .rotation3DEffect(.degrees(isFlipped ? 0 : -180),
                                  axis: (x: 0, y: 1, z: 0),
                                  perspective: 0.002)
        }
        .animation(.easeInOut(duration: 0.6), value: isFlipped)
        .onChange(of: isFlipped) { isFlipped in
            if isFlipped {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    isShowBack = true
                }
            }
        }
    }
}

