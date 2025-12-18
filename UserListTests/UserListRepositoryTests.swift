import XCTest
@testable import UserList

final class UserListRepositoryTests: XCTestCase {
    // Happy path test case
    func testFetchUsersSuccess() async throws {
        // Given
        let quantity = 2
        let repository = UserListRepository(executeDataRequest: mockExecuteDataRequest, quantity: quantity)
        
        // When
        let users = try await repository.fetchUsers(quantity: quantity)
        
        // Then
        XCTAssertEqual(users.count, quantity)
        XCTAssertEqual(users[0].name.first, "John")
        XCTAssertEqual(users[0].name.last, "Doe")
        XCTAssertEqual(users[0].dob.age, 31)
        XCTAssertEqual(users[0].picture.large, "https://example.com/large.jpg")
        
        XCTAssertEqual(users[1].name.first, "Jane")
        XCTAssertEqual(users[1].name.last, "Smith")
        XCTAssertEqual(users[1].dob.age, 26)
        XCTAssertEqual(users[1].picture.medium, "https://example.com/medium.jpg")
    }
    
    // Unhappy path test case: Invalid JSON response
    func testFetchUsersInvalidJSONResponse() async throws {
        // Given
        let quantity = 2
        let repository = UserListRepository(executeDataRequest: mockExcecuteBadDataRequest, quantity: quantity)
        
        // When
        do {
            _ = try await repository.fetchUsers(quantity: 2)
            XCTFail("Response should fail")
        } catch {
            // Then
            XCTAssertTrue(error is DecodingError)
        }
    }
}

