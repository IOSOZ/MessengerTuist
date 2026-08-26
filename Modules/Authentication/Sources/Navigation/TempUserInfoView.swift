//
//  TempUserInfoView.swift
//  Authentication
//
//  Created by Олег Зуев on 24.08.2026.
//

import SwiftUI

struct UserInfoView: View {
    let user: AuthUser

    var body: some View {
        VStack {
            Text(user.name ?? "No name")
            Text(user.email ?? "No email")
            Text(user.id)
        }
    }
}
