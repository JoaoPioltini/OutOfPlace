import SwiftUI

struct GridButton: View {
    let systemImage: String
    let name: String
    let isSelected: Bool
    let onSelect: () -> Void
    
    var body: some View {
        Button(action: onSelect) {
            
            ZStack {
                
                RoundedRectangle(cornerRadius: 15)
                    .foregroundStyle(Color.buttonColor)
                
                VStack(spacing: 12) {
                    
                    Image(systemName: systemImage)
                        .font(.system(size: 36, weight: .bold))
                        .foregroundStyle(Color.primaryBlue)
                    
                    Text(name)
                        .foregroundStyle(Color.primaryBlue)
                        .font(.headline)
                        .bold()
                }
            }
            .frame(height: 130)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(
                        isSelected ? Color.green : Color.clear,
                        lineWidth: 4
                    )
            )
            .animation(.easeInOut(duration: 0.2), value: isSelected)
        }
        .buttonStyle(.plain)
    }
}
