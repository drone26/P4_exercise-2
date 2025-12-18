//
//  UserListViewModel.swift
//  UserList
//
//  Created by Mathieu ARRIO on 16/12/2025.
//

import SwiftUI

final class UserListViewModel: ObservableObject {
    
    /// repository type
    private let repository: UserListRepositoryType
    
    /// Users data
    @Published var users: [User] = []
    
    /// User data loading status
    @Published var isLoading = false
    
    /// View layout type. By default is list view layout
    @Published var isGridView = false
    
    /// Error description caught by fetchUser
    @Published var errorMessage: String? = nil
    
    
    init(repository: UserListRepositoryType) {
        self.repository = repository
    }
    
    
    /// Fetch x users, catch fetch error and set errorMessage with error description
    /// x is by defaut the constant defaultQuantity
    @MainActor func fetchUsers() async {
        isLoading = true
        do {
            let users = try await repository.fetchUsers(quantity: defaultQuantity)
            self.users.append(contentsOf: users)
        } catch {
            self.errorMessage = error.localizedDescription
        }
        isLoading = false
    }
    
    
    /// Test if more date should be loaded
    /// - Parameter item: current user
    /// - Returns: true if the current user is the last of users
    func shouldLoadMoreData(currentItem item: User) -> Bool {
        guard let lastItem = users.last else { return false }
        return !isLoading && item.id == lastItem.id
    }
    
    /// Reload user data (remove all and fetch new user data)
    @MainActor func reloadUsers() async {
        users.removeAll()
        await fetchUsers()
    }
}
