import SwiftUI

struct BudgetView: View {
    let primaryColor = Color(red: 9/255, green: 33/255, blue: 52/255)
    let primaryOrangeColor = Color(red: 201/255, green: 107/255, blue: 70/255)
    let primaryPurpleColor = Color(red: 137/255, green: 132/255, blue: 210/255)
    let primaryLightBlueColor = Color(red: 19/255, green: 53/255, blue: 80/255)
    let psecondaryLightBlueColor = Color(red: 159/255, green: 195/255, blue: 198/255)
    
    @State private var selectedDate = Date()
    @State private var selectedIndex: Int? = 0
    @State private var budgetName = ""
    @State private var budgetValue = ""
    @Environment(\.dismiss) private var dismiss

    let options = ["Daily", "Weekly", "Monthly"]

    var body: some View {
        
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                
                // Title
                Text("Create Budget")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(
                        LinearGradient(
                            colors: [primaryOrangeColor, primaryPurpleColor],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, 20)
                
                // Budget Name
                VStack(alignment: .leading, spacing: 8) {
                    Text("Budget Name")
                        .foregroundColor(.white)
                        .font(.headline)
                    
                    TextField("Enter budget name", text: $budgetName)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(8)
                        .foregroundColor(.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(psecondaryLightBlueColor, lineWidth: 1.5)
                        )
                }
                
                // Budget Value
                VStack(alignment: .leading, spacing: 8) {
                    Text("Budget Value")
                        .foregroundColor(.white)
                        .font(.headline)
                    
                    TextField("Enter budget value", text: $budgetValue)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(8)
                        .foregroundColor(.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(psecondaryLightBlueColor, lineWidth: 1.5)
                        )
                }
                
                // Budget Type
                VStack(alignment: .leading, spacing: 8) {
                    Text("Budget Type")
                        .foregroundColor(.white)
                        .font(.headline)
                    
                    HStack(spacing: 10) {
                        ForEach(options.indices, id: \.self) { index in
                            Button(action: {
                                selectedIndex = index
                            }) {
                                Text(options[index])
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .padding(.vertical, 10)
                                    .padding(.horizontal, 20)
                                    .background(Color.gray.opacity(0.2))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(selectedIndex == index ? primaryOrangeColor : Color.clear, lineWidth: 2)
                                    )
                                    .cornerRadius(10)
                            }
                        }
                    }
                }
                
                // Start Date
                VStack(alignment: .leading, spacing: 8) {
                    Text("Start Date")
                        .foregroundColor(primaryOrangeColor)
                        .font(.headline)
                    
                    // Orange border + tint + padding
                    DatePicker("", selection: $selectedDate, displayedComponents: .date)
                        .datePickerStyle(.compact)
                        .labelsHidden()
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                        .tint(primaryOrangeColor)
                        .foregroundColor(primaryOrangeColor)
                    // changes selection highlight

                    // This shows the selected date as orange text
                    Text("Selected: \(selectedDate.formatted(date: .abbreviated, time: .omitted))")
                        .foregroundColor(primaryOrangeColor)
                        .font(.subheadline)
                }

                
                // Create Budget Button
                Button {
                        dismiss()
                    // Action
                } label: {
                    Text("Create Budget")
                        .font(.title2)
                        .padding()
                        .frame(maxWidth: .infinity, minHeight: 50)
                        .foregroundColor(.white)
                        .background(
                            LinearGradient(
                                colors: [primaryOrangeColor, primaryPurpleColor],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(12)
                }
                .padding(.top, 20)
            }
            .padding()
        }
        .background(primaryColor.ignoresSafeArea())
    }
}

#Preview {
    BudgetView()
}
