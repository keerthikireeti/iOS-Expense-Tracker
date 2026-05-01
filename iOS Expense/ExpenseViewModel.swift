import Foundation
import Combine

class ExpenseViewModel: ObservableObject {
    // Published property to automatically update views when data changes
    @Published var transactions: [Transaction] = [] {
        didSet {
            // Save to UserDefaults whenever transactions array changes
            saveTransactions()
        }
    }
    
    // Key for UserDefaults
    private let userDefaultsKey = "saved_transactions"
    
    init() {
        // Load data when ViewModel is initialized
        loadTransactions()
    }
    
    // MARK: - Data Persistence
    
    // Save transactions to UserDefaults using JSON encoding
    private func saveTransactions() {
        if let encodedData = try? JSONEncoder().encode(transactions) {
            UserDefaults.standard.set(encodedData, forKey: userDefaultsKey)
        }
    }
    
    // Load transactions from UserDefaults
    private func loadTransactions() {
        if let savedData = UserDefaults.standard.data(forKey: userDefaultsKey),
           let decodedTransactions = try? JSONDecoder().decode([Transaction].self, from: savedData) {
            self.transactions = decodedTransactions
        }
    }
    
    // MARK: - Intents
    
    // Add a new transaction
    func addTransaction(title: String, amount: Double, type: TransactionType, category: TransactionCategory) {
        let newTransaction = Transaction(title: title, amount: amount, type: type, category: category)
        transactions.insert(newTransaction, at: 0) // Insert at the beginning so newest is top
    }
    
    // Delete a transaction by id
    func deleteTransaction(id: UUID) {
        transactions.removeAll { $0.id == id }
    }
    
    // Delete a transaction by index set (for SwiftUI List)
    func deleteTransaction(at offsets: IndexSet) {
        transactions.remove(atOffsets: offsets)
    }
    
    // MARK: - Computed Properties for Summary
    
    // Total income calculation
    var totalIncome: Double {
        transactions.filter { $0.type == .income }.reduce(0) { $0 + $1.amount }
    }
    
    // Total expense calculation
    var totalExpense: Double {
        transactions.filter { $0.type == .expense }.reduce(0) { $0 + $1.amount }
    }
    
    // Total balance calculation
    var totalBalance: Double {
        totalIncome - totalExpense
    }
}
