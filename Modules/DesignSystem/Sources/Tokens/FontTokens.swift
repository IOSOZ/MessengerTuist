//
//  FontTokens.swift
//  DesignSystem
//
//  Created by Олег Зуев on 26.05.2026.
//

import Foundation
import SwiftUI

public enum FontTokens {
    public enum Heading {
        public static let h1 = DesignSystemFontFamily.Inter.extraBold.swiftUIFont(size: 24)
        public static let h2 = DesignSystemFontFamily.Inter.extraBold.swiftUIFont(size: 18)
        public static let h3 = DesignSystemFontFamily.Inter.extraBold.swiftUIFont(size: 16)
        public static let h4 = DesignSystemFontFamily.Inter.bold.swiftUIFont(size: 14)
        public static let h5 = DesignSystemFontFamily.Inter.bold.swiftUIFont(size: 12)
    }
    
    public enum Body {
        public static let xl = DesignSystemFontFamily.Inter.regular.swiftUIFont(size: 18)
        public static let l = DesignSystemFontFamily.Inter.regular.swiftUIFont(size: 16)
        public static let m = DesignSystemFontFamily.Inter.regular.swiftUIFont(size: 14)
        public static let s = DesignSystemFontFamily.Inter.regular.swiftUIFont(size: 12)
        public static let xs = DesignSystemFontFamily.Inter.medium.swiftUIFont(size: 10)
    }
    
    public enum Action {
        public static let l = DesignSystemFontFamily.Inter.semiBold.swiftUIFont(size: 14)
        public static let m = DesignSystemFontFamily.Inter.semiBold.swiftUIFont(size: 12)
        public static let s = DesignSystemFontFamily.Inter.semiBold.swiftUIFont(size: 10)
    }
    
    public enum Caption {
        public static let m = DesignSystemFontFamily.Inter.semiBold.swiftUIFont(size: 10)
    }
}
