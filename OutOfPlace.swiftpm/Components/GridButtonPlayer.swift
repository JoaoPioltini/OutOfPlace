import SwiftUI

struct GridButtonPlayer: View {
    let player: Player
    let isSelected: Bool
    @ObservedObject var viewModel: GameViewModel
    let onSelect: () -> Void
    
    @State private var width: CGFloat = 0
    
    var body: some View {
        Button {
            if !player.hasSeenWord {
                onSelect()
            }
        } label: {
            
            ZStack {
              
                RoundedRectangle(cornerRadius: 15)
                    .foregroundStyle(Color.buttonColor)
                
                VStack(spacing: 12) {
                    
                    Image(systemName: player.iconName.rawValue)
                        .font(.system(size: width * 0.35, weight: .bold))
                        .foregroundStyle(Color.primaryBlue)
                    
                    Text(player.name)
                        .foregroundStyle(Color.primaryBlue)
                        .font(.headline)
                        .bold()
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                }
            }
            .aspectRatio(1, contentMode: .fit)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(
                        isSelected ? Color.green : Color.clear,
                        lineWidth: 4
                    )
            )
            .opacity(player.hasSeenWord ? 0.5 : 1)
            .animation(.easeInOut(duration: 0.2), value: isSelected)
        }
        .buttonStyle(.plain)
        .disabled(player.hasSeenWord)
        .readSize { size in
            width = size.width
        }
    }
}
