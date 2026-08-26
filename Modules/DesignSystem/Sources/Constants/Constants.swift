//
//  Constants.swift
//  DesignSystem
//
//  Created by Олег Зуев on 01.07.2026.
//


import Foundation

// MARK: - AvatarSize
public enum AvatarSize: CaseIterable {
    case l
    case m
    case s
    
    public var value: CGFloat {
        switch self {
        case .l: return 80
        case .m: return 56
        case .s: return 40
        }
    }

    public var cornerRadius: CGFloat {
        value * 0.4
    }
}

// MARK: - InteractiveInputSize
public enum InteractiveInputSize: CaseIterable {
    /// 16
    case l
    /// 24
    case m
    /// 32
    case s
    
    public var value: CGFloat {
        switch self {
        case .l: return 16
        case .m: return 24
        case .s: return 32
        }
    }
    
    public var cornerRadius: CGFloat {
        value / 4
    }
}

// MARK: - Spacing
public enum Spacing {
    /// 4
    public static let x1: CGFloat = 4
    /// 8
    public static let x2: CGFloat = 8
    /// 12
    public static let x2_5: CGFloat = 12
    /// 16
    public static let x3: CGFloat = 16
    /// 24
    public static let x4: CGFloat = 24
    /// 32
    public static let x5: CGFloat = 32
    /// 40
    public static let x6: CGFloat = 40
}


public enum Size {
    /// 4
    public static let s4: CGFloat = 4
    /// 8
    public static let s8: CGFloat = 8
    /// 12
    public static let s12: CGFloat = 12
    /// 16
    public static let s16: CGFloat = 16
    /// 24
    public static let s24: CGFloat = 24
    /// 32
    public static let s32: CGFloat = 32
    /// 40
    public static let s40: CGFloat = 40
    /// 48
    public static let s48: CGFloat = 48
    /// 52
    public static let s52: CGFloat = 52
}
