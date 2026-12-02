import SwiftUI

struct HowToPlayView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Background()
            
            VStack(spacing: 28) {
                
                // Título
                Text("How To Play")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(Color.primaryBlue)
                
                // Cards
                VStack(spacing: 18) {
                    
                    HowToCard(
                        icon: "square.grid.2x2.fill",
                        title: "Choose a Theme",
                        description: "Pick the category you want to challenge yourself with."
                    )
                    
                    HowToCard(
                        icon: "eye.fill",
                        title: "Find the Odd One",
                        description: "Spot the item that does not belong to the group."
                    )
                    
                    HowToCard(
                        icon: "timer",
                        title: "Be Fast",
                        description: "Answer quickly to score more points."
                    )
                    
                    HowToCard(
                        icon: "trophy.fill",
                        title: "Beat Your Score",
                        description: "Try to improve and reach new high scores."
                    )
                }
                
                Spacer()
                
                Button("Got it!") {
                    dismiss()
                }
                .buttonStyle(.primary)
                .padding(.horizontal, 40)
            }
            .padding()
        }
    }
}
