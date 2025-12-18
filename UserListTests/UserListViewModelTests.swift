//
//  UserListViewModelTests.swift
//  UserList
//
//  Created by Mathieu ARRIO on 16/12/2025.
//

import XCTest
@testable import UserList

final class UserListViewModelTests: XCTestCase {
    
    /// Test FetchUser with valid user data
    @MainActor
    func testFetchUsers() async throws {
        // Given
        
        var viewModel: UserListViewModel!
        var repository: UserListRepository!
        let quantity = 2
        
        repository = UserListRepository(executeDataRequest: mockExecuteDataRequest, quantity: quantity)
        viewModel = UserListViewModel(repository: repository)
        print("testFetchUsersModelView(Given): \(viewModel.users.count)")
        
        // When
        await viewModel.fetchUsers()
        print("testFetchUsersModelView(When): \(viewModel.users.count)")

        // Then
        XCTAssertEqual(viewModel.users.count, quantity)
    }
    
    /// Test FetchUser with bad json and response
    @MainActor
    func testFetchUsersWithBadDataRequest() async throws {
        // Given
        
        var viewModel: UserListViewModel!
        var repository: UserListRepository!
        let quantity = 2
        
        repository = UserListRepository(executeDataRequest: mockExcecuteBadDataRequest, quantity: quantity)
        viewModel = UserListViewModel(repository: repository)
        
        // When
        await viewModel.fetchUsers()
            
        // Then
        XCTAssertNotNil(viewModel.errorMessage)
        XCTAssertTrue(viewModel.users.isEmpty)
    }
    
    /// Test if more data should be loaded
    @MainActor
    func testShoulLoadMoreData() async throws {
        // Given
        
        var viewModel: UserListViewModel!
        var repository: UserListRepository!
        let quantity = 2
        
        repository = UserListRepository(executeDataRequest: mockExecuteDataRequest, quantity: quantity)
        viewModel = UserListViewModel(repository: repository)
        await viewModel.fetchUsers()
                
        // When
        let currentItem = viewModel.users.last!
        let result = viewModel.shouldLoadMoreData(currentItem: currentItem)
        
        // Then
        XCTAssertTrue(result)
    }
    
    /// Test is more data should not be loaded
    @MainActor
    func testShoulNotLoadMoreData() async throws {
        // Given
        
        var viewModel: UserListViewModel!
        var repository: UserListRepository!
        let quantity = 2
        
        repository = UserListRepository(executeDataRequest: mockExecuteDataRequest, quantity: quantity)
        viewModel = UserListViewModel(repository: repository)
        await viewModel.fetchUsers()
                
        // When
        let currentItem = viewModel.users.first!
        let result = viewModel.shouldLoadMoreData(currentItem: currentItem)
        
        // Then
        XCTAssertFalse(result)
    }
    
    /// Test reload user data
    @MainActor
    func testReloadUser() async throws {
        // Given
        
        var viewModel: UserListViewModel!
        var repository: UserListRepository!
        let quantity = 2
        
        repository = UserListRepository(executeDataRequest: mockExecuteDataRequest, quantity: quantity)
        viewModel = UserListViewModel(repository: repository)
        await viewModel.fetchUsers()
        await viewModel.fetchUsers()
        await viewModel.fetchUsers()
        await viewModel.fetchUsers()
        print("testReloadUser(Given): \(viewModel.users.count)")
                
        // When
        await viewModel.reloadUsers()
        
        // Then
        XCTAssertEqual(viewModel.users.count, quantity)
    }
}

