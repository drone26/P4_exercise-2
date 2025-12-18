//
//  UserListGridView.swift
//  UserList
//
//  Created by Mathieu ARRIO on 16/12/2025.
//

import SwiftUI

/// View to display a list of user as a grid layout
struct UserListGridView: View {
    
    @ObservedObject var viewModel : UserListViewModel
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 150))]) {
                ForEach(viewModel.users) { user in
                    // Navigation link to display user detail
                    NavigationLink(destination: UserDetailView(user: user)) {
                        VStack {
                            // Display user as grid style
                            UserView(userViewType: ViewType.grid, user: user)
                        }
                    }
                    .task {
                        // Load more users in case of (infinite) scrooling
                        if viewModel.shouldLoadMoreData(currentItem: user) {
                            await viewModel.fetchUsers()
                        }
                    }
                }
            }
        }
        // Refresh gesture to reloadUser (remove all & load new users)
        .refreshable {
            Task {
                await viewModel.reloadUsers()
            }
        }
    }
}

#Preview {
    UserListGridView(
        viewModel: UserListViewModel(
            repository: UserListRepository()
        )
    )
}
