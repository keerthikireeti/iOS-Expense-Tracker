import SwiftUI

struct AddTransactionView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: ExpenseViewModel
    
    // Form States
    @State private var title: String = ""
    @State private var amountString: String = ""
    @State private var type: TransactionType = .expense
    @State private var category: TransactionCategory = .food
    
    // Gradient Background to match main app theme
    let backgroundGradient = LinearGradient(
        gradient: Gradient(colors: [Color.purple.opacity(0.8), Color.blue.opacity(0.8)]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background
                backgroundGradient.ignoresSafeArea()
                
                // Form content
                ScrollView {
                    VStack(spacing: 24) {
                        
                        // Transaction Type Picker
                        Picker("Type", selection: $type) {
                            ForEach(TransactionType.allCases, id: \.self) { type in
                                Text(type.rawValue).tag(type)
                            }
                        }
                        .pickerStyle(SegmentedPickerStyle())
                        .padding()
                        .background(.ultraThinMaterial)
                        .cornerRadius(15)
                        
                        // Input Fields
                        VStack(spacing: 16) {
                            TextField("Title", text: $title)
                                .padding()
                                .background(.ultraThinMaterial)
                                .cornerRadius(15)
                                .foregroundColor(.white)
                            
                            TextField("Amount", text: $amountString)
                                .keyboardType(.decimalPad)
                                .padding()
                                .background(.ultraThinMaterial)
                                .cornerRadius(15)
                                .foregroundColor(.white)
                        }
                        
                        // Category Picker
                        VStack(alignment: .leading) {
                            Text("Category")
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding(.leading, 4)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(TransactionCategory.allCases, id: \.self) { cat in
                                        CategoryButton(
                                            category: cat,
                                            isSelected: category == cat,
                                            action: { category = cat }
                                        )
                                    }
                                }
                                .padding(.vertical, 8)
                            }
                        }
                        
                        Spacer(minLength: 40)
                        
                        // Save Button
                        Button(action: saveTransaction) {
                            Text("Save Transaction")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(15)
                                .shadow(color: Color.blue.opacity(0.5), radius: 10, x: 0, y: 5)
                        }
                        .disabled(title.isEmpty || amountString.isEmpty)
                        .opacity((title.isEmpty || amountString.isEmpty) ? 0.6 : 1.0)
                    }
                    .padding()
                }
            }
            .navigationTitle("New Transaction")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.title3)
                    }
                }
            }
        }
        // Apply dark mode so inputs and pickers contrast nicely with the gradient
        .preferredColorScheme(.dark)
    }
    
    private func saveTransaction() {
        guard let amount = Double(amountString.replacingOccurrences(of: ",", with: ".")) else { return }
        
        viewModel.addTransaction(
            title: title,
            amount: amount,
            type: type,
            category: category
        )
        
        dismiss()
    }
}

// Subview for selectable Category Button
struct CategoryButton: View {
    var category: TransactionCategory
    var isSelected: Bool
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                ZStack {
                    Circle()
                        .fill(isSelected ? category.color : Color.white.opacity(0.1))
                        .frame(width: 60, height: 60)
                    
                    Image(systemName: category.iconName)
                        .font(.title2)
                        .foregroundColor(isSelected ? .white : category.color)
                }
                
                Text(category.rawValue)
                    .font(.caption)
                    .foregroundColor(isSelected ? .white : .white.opacity(0.7))
                    .lineLimit(1)
                    .frame(width: 70)
            }
        }
        // Pop animation
        .scaleEffect(isSelected ? 1.1 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isSelected)
    }
}
