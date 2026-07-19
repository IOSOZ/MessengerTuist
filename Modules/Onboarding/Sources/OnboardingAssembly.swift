//
//  OnboardingAssembly.swift
//  Onboarding
//
//  Created by Олег Зуев on 17.07.2026.
//

import SwiftUI

public enum OnboardingAssembly {
    public static func makeView(onFinished: @escaping () -> Void) -> some View {
        OnboardingView(onFinished: onFinished)
    }
}

