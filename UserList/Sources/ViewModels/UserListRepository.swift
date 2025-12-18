import Foundation

/// interface used for fetching repository data source
protocol UserListRepositoryType {
    func fetchUsers(quantity: Int) async throws -> [User]
}

/// UserListRepository class define the user data repository
final class UserListRepository: UserListRepositoryType {

    private let executeDataRequest: (URLRequest) async throws -> (Data, URLResponse)
    
    /// UserListRepository init class
    /// - Parameters:
    ///   - executeDataRequest: closure for executing the data request from a url request to get a tuple of data and url response
    ///   - quantity: number of data raws to be requested. Defaut value is defaultQuantity
    init(
        executeDataRequest: @escaping (URLRequest) async throws -> (Data, URLResponse) = URLSession.shared.data(for:),
        quantity: Int = defaultQuantity
    ) {
        self.executeDataRequest = executeDataRequest
    }
    
    /// Fetch users data from the API (http(s) GET)
    /// - Parameter quantity: number of user to fetch
    /// - Returns: user array that containt mapped json result of the API
    /// Throw error in case of invalid URL, request fails or bad json format
    @MainActor
    func fetchUsers(quantity: Int) async throws -> [User] {
        guard let url = URL(string: apiUrl) else {
            throw URLError(.badURL)
        }

        let request = try URLRequest(
            url: url,
            method: .GET,
            parameters: [
                "results": quantity
            ]
        )

        let (data, _) = try await executeDataRequest(request)

        let response = try JSONDecoder().decode(UserListResponse.self, from: data)
        
        return response.results.map(User.init)
    }
}
