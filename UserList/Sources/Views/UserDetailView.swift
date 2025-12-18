//
//  UserDetailView.swift
//  UserDetailView
//
//  Created by Mathieu ARRIO on 16/12/2025.
//
import SwiftUI

/// View to display a user detail
struct UserDetailView: View {
    let user: User
    
    var body: some View {
        VStack {
            // Display user as detail style
            UserView(userViewType: ViewType.detail, user: user)
            .padding()
            
            Spacer()
        }
        .navigationTitle("\(user.name.first) \(user.name.last)")
    }
}
