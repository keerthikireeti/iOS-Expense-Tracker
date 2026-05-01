import SwiftUI

struct SummaryCardView: View {
    @ObservedObject var viewModel: ExpenseViewModel
    
    var body: some View {
        VStack(spacing: 20) {
            // Total Balance Section
            VStack(spacing: 8) {
                Text("Total Balance")
                    .font(.headline)
                    .foregroundColor(.white.opacity(0.8))
                
                Text("$\(viewModel.totalBalance, specifier: "%.2f")")
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
            }
            
            // Income & Expense Row
            HStack(spacing: 40) {
                // Income
                SummaryItemView(
                    title: "Income",
                    amount: viewModel.totalIncome,
                    iconName: "arrow.down.circle.fill",
                    color: .green
                )
                
                // Expense
                SummaryItemView(
                    title: "Expense",
                    amount: viewModel.totalExpense,
                    iconName: "arrow.up.circle.fill",
                    color: .red
                )
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        // Glassmorphism effect
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(.ultraThinMaterial)
                .shadow(color: Color.black.opacity(0.2), radius: 15, x: 0, y: 10)
        )
        // A subtle border for the glass effect
        .overlay(
            RoundedRectangle(cornerRadius: 30)
                .stroke(Color.white.opacity(0.3), lineWidth: 1)
        )
        .padding(.horizontal)
    }
}

// Subview for the Income/Expense columns
struct SummaryItemView: View {
    var title: String
    var amount: Double
    var iconName: String
    var color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 4) {
                Image(systemName: iconName)
                    .foregroundColor(color)
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.8))
            }
            
            Text("$\(amount, specifier: "%.2f")")
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(.white)
        }
    }
}
