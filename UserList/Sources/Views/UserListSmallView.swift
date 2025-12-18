//
//  UserListSmallView.swift
//  UserList
//
//  Created by Mathieu ARRIO on 16/12/2025.
//

import SwiftUI

/// View to display a list of user as a list layout
struct UserListSmallView: View {

    @ObservedObject var viewModel : UserListViewModel

    var body: some View {
        List(viewModel.users) { user in
            NavigationLink(destination: UserDetailView(user: user)) {
                HStack {
                    // Display user as list (row) style
                    UserView(userViewType: ViewType.list, user: user)
                }
            }
            // Load more users in case of (infinite) scrooling
            .task {
                if viewModel.shouldLoadMoreData(currentItem: user) {
                    await viewModel.fetchUsers()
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
    UserListSmallView(
        viewModel: UserListViewModel(
            repository: UserListRepository()
        )
    )
}
