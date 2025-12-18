//
//  UserListRepositoryNetworkMocks.swift
//  UserList
//
//  Created by Mathieu ARRIO on 16/12/2025.
//

import Foundation

/// Mock api json response - Json data and http response are valid
/// - Parameters:
///   - request: URLRequest (url, method, parameters)
/// - Returns: tuple (data (valid json) and valid http request response)
public func mockExecuteDataRequest(_ request: URLRequest) async throws -> (Data, URLResponse) {
    // Create mock data with a sample JSON response
    let sampleJSON = """
            {
                "results": [
                    {
                        "name": {
                            "title": "Mr",
                            "first": "John",
                            "last": "Doe"
                        },
                        "dob": {
                            "date": "1990-01-01",
                            "age": 31
                        },
                        "picture": {
                            "large": "https://example.com/large.jpg",
                            "medium": "https://example.com/medium.jpg",
                            "thumbnail": "https://example.com/thumbnail.jpg"
                        }
                    },
                    {
                        "name": {
                            "title": "Ms",
                            "first": "Jane",
                            "last": "Smith"
                        },
                        "dob": {
                            "date": "1995-02-15",
                            "age": 26
                        },
                        "picture": {
                            "large": "https://example.com/large.jpg",
                            "medium": "https://example.com/medium.jpg",
                            "thumbnail": "https://example.com/thumbnail.jpg"
                        }
                    }
                ]
            }
        """
    
    let data = sampleJSON.data(using: .utf8)!
    let response = HTTPURLResponse(url: request.url!, statusCode: 200, httpVersion: nil, headerFields: nil)!
    return (data, response)
}

/// Mock api json response - Json data and http response are invalid
/// - Parameters:
///   - request: URLRequest (url, method, parameters)
/// - Returns: tuple (data (invalid json) and invalid http request response)
public func mockExcecuteBadDataRequest(_ request: URLRequest) async throws -> (Data, URLResponse) {
    let invalidJSONData = "invalid JSON".data(using: .utf8)!
    let invalidJSONResponse = HTTPURLResponse(
        url: URL(string: "https://example.com")!,
        statusCode: 200,
        httpVersion: nil,
        headerFields: nil
    )!

    return (invalidJSONData, invalidJSONResponse)
}
