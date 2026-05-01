import Foundation
import SwiftUI

// Enum defining if the transaction is Income or Expense
enum TransactionType: String, Codable, CaseIterable {
    case income = "Income"
    case expense = "Expense"
}

// Enum defining the category with corresponding SF Symbol icons
enum TransactionCategory: String, Codable, CaseIterable {
    case food = "Food & Dining"
    case transport = "Transportation"
    case salary = "Salary"
    case entertainment = "Entertainment"
    case utilities = "Utilities"
    case shopping = "Shopping"
    case health = "Health & Fitness"
    case other = "Other"
    
    // Returns the SF Symbol name for the category
    var iconName: String {
        switch self {
        case .food: return "fork.knife"
        case .transport: return "car.fill"
        case .salary: return "banknote.fill"
        case .entertainment: return "tv.fill"
        case .utilities: return "bolt.fill"
        case .shopping: return "bag.fill"
        case .health: return "heart.fill"
        case .other: return "star.fill"
        }
    }
    
    // Returns a color associated with the category
    var color: Color {
        switch self {
        case .food: return .orange
        case .transport: return .blue
        case .salary: return .green
        case .entertainment: return .purple
        case .utilities: return .yellow
        case .shopping: return .pink
        case .health: return .red
        case .other: return .gray
        }
    }
}

// Main Model for a single transaction
struct Transaction: Identifiable, Codable {
    var id: UUID
    var title: String
    var amount: Double
    var date: Date
    var type: TransactionType
    var category: TransactionCategory
    
    // Initializer with default UUID and Date
    init(id: UUID = UUID(), title: String, amount: Double, date: Date = Date(), type: TransactionType, category: TransactionCategory) {
        self.id = id
        self.title = title
        self.amount = amount
        self.date = date
        self.type = type
        self.category = category
    }
}
