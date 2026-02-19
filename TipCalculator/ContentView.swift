//
//  ContentView.swift
//  TipCalculator
//
//  Created by Jonathan Chua on 2/17/26.
//

import SwiftUI

struct ContentView: View {
    let calculation = Calculation()
    
    @State private var enteredAmount: String = ""
    @State private var tipSlider: Double = 15
    @State private var showInvalidAmountAlert: Bool = false
    
    var amount: Double {
        guard let number = Double(enteredAmount) else {
            return 0
        }
        return number
    }
    var tip: Double {
        return calculation.calculateTip(of: amount, with: tipSlider) ?? 0
    }
    var totalAmount: Double {
        return amount + tip
    }
    
    var body: some View {
        VStack(spacing: 40) {
            VStack {
                Text("Enter Bill Amount")
                    .foregroundColor(.secondary)
                
                TextField("0.00", text: $enteredAmount)
                    .font(.system(size: 70, weight: .semibold, design: .rounded))
                    .keyboardType(.decimalPad)
                    .multilineTextAlignment(.center)
                    .onChange(of: enteredAmount) {
                        showInvalidAmountAlert = !calculation.validateInput(enteredAmount)
                    }
            }
            
            Text("Tip: \(tipSlider, specifier: "%.0f")%")
            
            Slider(value: $tipSlider, in: 0...50, step: 1)
            
            VStack {
                Text("Tip")
                    .foregroundColor(.secondary)
                    .font(.caption)
                Text(tip, format: .currency(code: "USD"))
                    .font(.title.bold())
            }
            .padding(.top, 20)
            
            VStack {
                Text("Total")
                    .foregroundColor(.secondary)
                    .font(.caption)
                Text(totalAmount, format: .currency(code: "USD"))
                    .font(.title.bold())
            }
        }
        .padding(30)
        .alert("Invalid Amount", isPresented: $showInvalidAmountAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Please enter a valid bill amount.")
        }
    }
}
    
#Preview {
    ContentView()
}
    
struct Calculation {
    func calculateTip(of enteredAmount: Double, with tip: Double) -> Double? {
        guard enteredAmount >= 0 && tip >= 0 else { return nil }
        let tipPercentage = tip / 100
        return enteredAmount * tipPercentage
    }
    
    func validateInput(_ input: String) -> Bool {
        guard (Double(input) != nil) else { return false }
        return true
    }
}
