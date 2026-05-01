import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ExpenseViewModel()
    @State private var showingAddTransaction = false
    
    // Background gradient setup
    let backgroundGradient = LinearGradient(
        gradient: Gradient(colors: [Color.purple.opacity(0.8), Color.blue.opacity(0.8)]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    var body: some View {
        NavigationView {
            ZStack {
                // Main Gradient Background
                backgroundGradient.ignoresSafeArea()
                
                VStack(spacing: 20) {
                    // Top Floating Summary Card
                    SummaryCardView(viewModel: viewModel)
                        .padding(.top, 10)
                    
                    // Transaction List Header
                    HStack {
                        Text("Recent Transactions")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Spacer()
                    }
                    .padding(.horizontal)
                    
                    // Transaction List
                    if viewModel.transactions.isEmpty {
                        // Empty State
                        Spacer()
                        VStack(spacing: 16) {
                            Image(systemName: "tray.fill")
                                .font(.system(size: 60))
                                .foregroundColor(.white.opacity(0.5))
                            Text("No transactions yet.\nTap + to add one!")
                                .multilineTextAlignment(.center)
                                .foregroundColor(.white.opacity(0.7))
                        }
                        Spacer()
                    } else {
                        // Scrollable List
                        ScrollView {
                            LazyVStack(spacing: 12) {
                                ForEach(viewModel.transactions) { transaction in
                                    TransactionRowView(transaction: transaction)
                                        // Swipe to delete capability
                                        .contextMenu {
                                            Button(role: .destructive) {
                                                withAnimation {
                                                    viewModel.deleteTransaction(id: transaction.id)
                                                }
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                }
                            }
                            .padding(.bottom, 80) // Padding for the floating button
                        }
                    }
                }
                
                // Floating Action Button (+)
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button(action: {
                            showingAddTransaction = true
                        }) {
                            Image(systemName: "plus")
                                .font(.system(size: 24, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(width: 65, height: 65)
                                .background(
                                    Circle()
                                        .fill(Color.blue)
                                        .shadow(color: Color.blue.opacity(0.5), radius: 10, x: 0, y: 5)
                                )
                                .overlay(
                                    Circle()
                                        .stroke(Color.white.opacity(0.3), lineWidth: 1)
                                )
                        }
                        .padding()
                        // Spring animation applied implicitly when tapping
                    }
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showingAddTransaction) {
                AddTransactionView(viewModel: viewModel)
            }
        }
    }
}

// Preview Provider for SwiftUI Canvas
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
