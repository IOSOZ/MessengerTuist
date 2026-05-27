//
//  Colors.swift
//  DesignSystem
//
//  Created by Олег Зуев on 26.05.2026.
//

import SwiftUI
import Foundation

public enum ColorTokens {
    public enum Highlight {
        public static let darkest = Color("Highlight100", bundle: .module)
        public static let dark = Color("Highlight200", bundle: .module)
        public static let medium = Color("Highlight300", bundle: .module)
        public static let light = Color("Highlight400", bundle: .module)
        public static let lightest = Color("Highlight500", bundle: .module)
    }
    
    public enum NeutralLight {
        public static let darkest = Color("NeutralLight100", bundle: .module)
        public static let dark = Color("NeutralLight200", bundle: .module)
        public static let medium = Color("NeutralLight300", bundle: .module)
        public static let light = Color("NeutralLight400", bundle: .module)
        public static let lightest = Color("NeutralLight400", bundle: .module)
    }
    
    public enum NeutralDark {
        public static let darkest = Color("NeutralDark100", bundle: .module)
        public static let dark = Color("NeutralDark200", bundle: .module)
        public static let medium = Color("NeutralDark300", bundle: .module)
        public static let light = Color("NeutralDark400", bundle: .module)
        public static let lightest = Color("NeutralDark400", bundle: .module)
    }
    
    public enum Success {
        public static let dark = Color("Success100", bundle: .module)
        public static let medium = Color("Success200", bundle: .module)
        public static let light = Color("Success300", bundle: .module)
    }
    
    public enum Warning {
        public static let darkest = Color("Warning100", bundle: .module)
        public static let dark = Color("Warning200", bundle: .module)
        public static let medium = Color("Warning300", bundle: .module)
    }
    
    public enum Error {
        public static let darkest = Color("Error100", bundle: .module)
        public static let dark = Color("Error200", bundle: .module)
        public static let medium = Color("Error100", bundle: .module)
    }
}

