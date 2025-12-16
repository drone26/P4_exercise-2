//
//  UserListGridView.swift
//  UserList
//
//  Created by Mathieu ARRIO on 16/12/2025.
//

import SwiftUI

struct UserListGridView: View {

    @ObservedObject var viewModel : UserListViewModel

    var body: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 150))]) {
                ForEach(viewModel.users) { user in
                    NavigationLink(destination: UserDetailView(user: user)) {
                        VStack {
                            AsyncImage(url: URL(string: user.picture.medium)) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 150, height: 150)
                                    .clipShape(Circle())
                            } placeholder: {
                                ProgressView()
                                    .frame(width: 150, height: 150)
                                    .clipShape(Circle())
                            }

                            Text("\(user.name.first) \(user.name.last)")
                                .font(.headline)
                                .multilineTextAlignment(.center)
                        }

                    }
                    .task {
                        print("Appear (before fetch) :\(viewModel.users.count)")
                        if viewModel.shouldLoadMoreData(currentItem: user) {
                            await viewModel.fetchUsers()
                            print("Appear (after fetch) :\(viewModel.users.count)")
                        }
                    }
                }
            }
        }
        .refreshable {
            print("Refreshable (before) : \(viewModel.users.count)")
            await viewModel.reloadUsers()
            print("Refreshable (after) : \(viewModel.users.count)")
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
