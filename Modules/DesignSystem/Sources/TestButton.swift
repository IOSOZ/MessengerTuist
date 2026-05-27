//
//  TestButton.swift
//  MessengerApp
//
//  Created by Олег Зуев on 25.05.2026.
//

import SwiftUI

public struct TestButton: View {
    private let title: String
    private let action: () -> Void
    
    public init(title: String, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }
    
    public var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(ColorTokens.Error.dark)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        TestButton(title: "Тест") {
            
        }
    }
}
