import SwiftUI

struct TransactionRowView: View {
    var transaction: Transaction
    
    var body: some View {
        HStack(spacing: 16) {
            // Category Icon
            ZStack {
                Circle()
                    .fill(transaction.category.color.opacity(0.2))
                    .frame(width: 50, height: 50)
                
                Image(systemName: transaction.category.iconName)
                    .font(.title3)
                    .foregroundColor(transaction.category.color)
            }
            
            // Transaction Details
            VStack(alignment: .leading, spacing: 6) {
                Text(transaction.title)
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text(transaction.date, style: .date)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.6))
            }
            
            Spacer()
            
            // Amount
            Text(transaction.type == .income ? "+$\(transaction.amount, specifier: "%.2f")" : "-$\(transaction.amount, specifier: "%.2f")")
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(transaction.type == .income ? .green : .red)
        }
        .padding()
        // Row Glassmorphism
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial)
                .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 5)
        )
        // Subtle Border
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.2), lineWidth: 1)
        )
        // Remove default list row background
        .listRowBackground(Color.clear)
        .listRowSeparator(.hidden)
        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
    }
}
