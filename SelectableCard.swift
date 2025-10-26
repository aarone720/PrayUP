import SwiftUI

/// Selectable card component for choices during onboarding.
///
/// ## Purpose
/// Reusable card component for single or multiple selection scenarios.
///
/// ## Include
/// - Card appearance with selection state
/// - Icon and text display
/// - Touch handling
///
/// ## Don't Include
/// - Selection logic (handled by parent)
/// - Data persistence
/// - Navigation
///
/// ## Lifecycle & Usage
/// Used in onboarding steps and settings for option selection.
///
struct SelectableCard: View {
  let title: String
  let icon: String?
  let isSelected: Bool
  let onTap: () -> Void
  
  var body: some View {
    Button(action: onTap) {
      HStack(spacing: 12) {
        if let icon = icon {
          Image(systemName: icon)
            .font(.title3)
            .foregroundStyle(isSelected ? Theme.Colors.primary : Theme.Colors.secondaryText)
            .frame(width: 24)
        }
        
        Text(title)
          .font(Theme.Typography.body)
          .foregroundStyle(isSelected ? Theme.Colors.primary : Theme.Colors.primaryText)
        
        Spacer()
        
        Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
          .font(.title3)
          .foregroundStyle(isSelected ? Theme.Colors.primary : Theme.Colors.secondaryText)
      }
      .padding(16)
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(isSelected ? Theme.Colors.primary.opacity(0.1) : Theme.Colors.secondaryBackground)
      .overlay(
        RoundedRectangle(cornerRadius: 12)
          .stroke(isSelected ? Theme.Colors.primary : Color.clear, lineWidth: 2)
      )
      .clipShape(RoundedRectangle(cornerRadius: 12))
    }
    .buttonStyle(PlainButtonStyle())
  }
}

#Preview {
  VStack(spacing: 8) {
    SelectableCard(
      title: "Option 1",
      icon: "star.fill",
      isSelected: false,
      onTap: {}
    )
    
    SelectableCard(
      title: "Option 2 (Selected)",
      icon: "heart.fill", 
      isSelected: true,
      onTap: {}
    )
    
    SelectableCard(
      title: "Option without icon",
      icon: nil,
      isSelected: false,
      onTap: {}
    )
  }
  .padding()
}