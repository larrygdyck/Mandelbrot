//
//  BigFloat.swift
//  Mandelbrot
//
//  Created by Larry on 2026-05-06.
//

import Foundation

// A wrapper around Decimal for arbitrary precision arithmetic
struct BigFloat: CustomStringConvertible {
    var value: Decimal
    
    init(_ value: Decimal) {
        self.value = value
    }
    
    init(_ value: Double) {
        self.value = Decimal(value)
    }
    
    init(_ value: Int) {
        self.value = Decimal(value)
    }
    
    init(_ string: String) {
        self.value = Decimal(string: string) ?? 0
    }
    
    var description: String {
        return NSDecimalNumber(decimal: value).description
    }
    
    var doubleValue: Double {
        return NSDecimalNumber(decimal: value).doubleValue
    }
    
    // Arithmetic operations
    static func + (lhs: BigFloat, rhs: BigFloat) -> BigFloat {
        var result = Decimal()
        var l = lhs.value
        var r = rhs.value
        NSDecimalAdd(&result, &l, &r, .plain)
        return BigFloat(result)
    }
    
    static func - (lhs: BigFloat, rhs: BigFloat) -> BigFloat {
        var result = Decimal()
        var l = lhs.value
        var r = rhs.value
        NSDecimalSubtract(&result, &l, &r, .plain)
        return BigFloat(result)
    }
    
    static func * (lhs: BigFloat, rhs: BigFloat) -> BigFloat {
        var result = Decimal()
        var l = lhs.value
        var r = rhs.value
        NSDecimalMultiply(&result, &l, &r, .plain)
        return BigFloat(result)
    }
    
    static func / (lhs: BigFloat, rhs: BigFloat) -> BigFloat {
        var result = Decimal()
        var l = lhs.value
        var r = rhs.value
        NSDecimalDivide(&result, &l, &r, .plain)
        return BigFloat(result)
    }
    
    // Comparison
    static func < (lhs: BigFloat, rhs: BigFloat) -> Bool {
        return lhs.value < rhs.value
    }
    
    static func > (lhs: BigFloat, rhs: BigFloat) -> Bool {
        return lhs.value > rhs.value
    }
    
    static func <= (lhs: BigFloat, rhs: BigFloat) -> Bool {
        return lhs.value <= rhs.value
    }
    
    static func >= (lhs: BigFloat, rhs: BigFloat) -> Bool {
        return lhs.value >= rhs.value
    }
    
    // Negate
    static prefix func - (value: BigFloat) -> BigFloat {
        var result = value.value
        result.negate()
        return BigFloat(result)
    }
    
    // Length squared for complex numbers
    func lengthSquared() -> BigFloat {
        return self * self
    }
}

struct ComplexBigFloat {
    var real: BigFloat
    var imaginary: BigFloat
    
    init(_ real: BigFloat, _ imaginary: BigFloat) {
        self.real = real
        self.imaginary = imaginary
    }
    
    init(_ real: Double, _ imaginary: Double) {
        self.real = BigFloat(real)
        self.imaginary = BigFloat(imaginary)
    }
    
    var lengthSquared: BigFloat {
        return real * real + imaginary * imaginary
    }
    
    var length: BigFloat {
        return BigFloat(sqrt(lengthSquared.doubleValue))
    }
    
    static func + (lhs: ComplexBigFloat, rhs: ComplexBigFloat) -> ComplexBigFloat {
        return ComplexBigFloat(lhs.real + rhs.real, lhs.imaginary + rhs.imaginary)
    }
    
    static func * (lhs: ComplexBigFloat, rhs: ComplexBigFloat) -> ComplexBigFloat {
        let real = lhs.real * rhs.real - lhs.imaginary * rhs.imaginary
        let imag = lhs.real * rhs.imaginary + lhs.imaginary * rhs.real
        return ComplexBigFloat(real, imag)
    }
}
