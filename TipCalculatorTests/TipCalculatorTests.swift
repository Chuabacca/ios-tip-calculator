//
//  TipCalculatorTests.swift
//  TipCalculatorTests
//
//  Created by Jonathan Chua on 2/17/26.
//

import Testing
@testable import TipCalculator

struct TipCalculatorTests {

    @Test func testSuccessfulTipCalculation() async throws {
        let enteredAmount = 100.0
        let tipSlider = 25.0
        let calculation = await Calculation()

        let tip = await calculation.calculateTip(of: enteredAmount, with: tipSlider)

        #expect(tip == 25.0)
    }
    
    @Test func testInvalidBillInput() async throws {
        amoun
    }

}
