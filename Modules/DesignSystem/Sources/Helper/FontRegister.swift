//
//  FontRegister.swift
//  DesignSystem
//
//  Created by Олег Зуев on 27.05.2026.
//

import CoreText
import Foundation


public enum FontRegister {
    public static func registerFonts() {
        registerFont(named: "Inter.ttf")
    }

    private static func registerFont(named fontName: String) {
        guard let fontURL = Bundle.module.url(
            forResource: fontName,
            withExtension: nil
        ) else {
            print("Font not found: \(fontName)")
            return
        }

        var error: Unmanaged<CFError>?
        CTFontManagerRegisterFontsForURL(
            fontURL as CFURL,
            .process,
            &error
        )

        if let error {
            print("Font registration error: \(error.takeRetainedValue())")
        }
    }
}
