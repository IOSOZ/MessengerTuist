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
        public static let h1 =  Font.custom("Inter-Regular_ExtraBold", size: 24)
        public static let h2 = Font.custom("Inter-Regular_ExtraBold", size: 18)
        public static let h3 = Font.custom("Inter-Regular_ExtraBold", size: 16)
        public static let h4 = Font.custom("Inter-Regular_Bold", size: 14)
        public static let h5 = Font.custom("Inter-Regular_Bold", size: 12)
    }
    
    public enum Body {
        public static let xl = Font.custom("Inter-Regular", size: 18)
        public static let l = Font.custom("Inter-Regular", size: 16)
        public static let m = Font.custom("Inter-Regular", size: 14)
        public static let s = Font.custom("Inter-Regular", size: 12)
        public static let xs = Font.custom("Inter-Regular_Medium", size: 10)
    }
    
    public enum Action {
        public static let l = Font.custom("Inter-Regular_SemiBold", size: 14)
        public static let m = Font.custom("Inter-Regular_SemiBold", size: 12)
        public static let s = Font.custom("Inter-Regular_SemiBold", size: 10)
    }
    
    public enum Caption {
        public static let m = Font.custom("Inter-Regular_SemiBoldr", size: 10)
    }
}
