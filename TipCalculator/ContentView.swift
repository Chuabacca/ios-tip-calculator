//
//  ContentView.swift
//  TipCalculator
//
//  Created by Jonathan Chua on 2/17/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var enteredAmount: String = ""
    @State private var tipAmount: Double = 0
    @State private var totalAmount: Double = 0
    @State private var tipSlider: Double = 15
    @State private var showInvalidAmountAlert: Bool = false
    
    var body: some View {
        VStack(spacing: 40) {
            VStack {
                Text("Enter Bill Amount")
                    .foregroundColor(.secondary)
                
                TextField("0.00", text: $enteredAmount)
                    .font(.system(size: 70, weight: .semibold, design: .rounded))
                    .keyboardType(.decimalPad)
                    .multilineTextAlignment(.center)
            }
            
            Text("Tip: \(tipSlider, specifier: "%.0f")%")
            
            Slider(value: $tipSlider, in: 0...50, step: 1)
                .onChange(of: tipSlider) {
                    guard let amount = Double(enteredAmount) else {
                        showInvalidAmountAlert = true
                        return
                    }
                    
                    guard let tip = Calculation().calculateTip(of: amount, with: tipSlider) else {
                        print("Bill amount cannot be negative.")
                        return
                    }
                    
                    tipAmount = tip
                    totalAmount = amount + tipAmount
                }
            
            VStack {
                Text("Tip")
                    .foregroundColor(.secondary)
                    .font(.caption)
                Text(tipAmount, format: .currency(code: "USD"))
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
}
