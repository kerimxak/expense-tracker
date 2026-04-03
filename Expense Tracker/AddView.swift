//
//  AddView.swift
//  Expense Tracker
//
//  Created by Kerim Ak on 29.03.2026.
//

import SwiftUI

struct AddView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var name = ""
    @State private var type = "Personal"
    @State private var amount = 0.0
    @State private var showingAlert = false

    
    var expenses: Expenses
    
    let types = ["Business", "Personal"]

    var body: some View {
        NavigationStack{
            Form{
                TextField("Name", text: $name)
                
                Picker("Type", selection: $type){
                    ForEach(types, id:\.self){
                        Text($0)
                    }
                }
                
                TextField("Amount", value: $amount, format: .currency(code: "USD"))
                    .keyboardType(.decimalPad)
            }
            .navigationTitle("Add new Expense")
            .toolbar {
                Button("Save"){
                    if name.isEmpty || amount == 0.0 {
                        showingAlert = true
                    } else{
                        let item = ExpenseItem(name: name, type: type, amount: amount)
                        expenses.items.append(item)
                        
                        dismiss()
                    }
                }
            }
            .alert("It's empty", isPresented: $showingAlert) {
                // add a button if u want
            } message: {
                Text("Add all the info")
            }
        }
    }
}

#Preview {
    AddView(expenses: Expenses())
}
