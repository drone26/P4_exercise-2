//
//  UserView.swift
//  UserList
//
//  Created by Mathieu ARRIO on 17/12/2025.
//

import SwiftUI

// View to display a user in case of the view type (list, grid, detail)
struct UserView: View {
    var userViewType: ViewType
    var user: User
    
    var body: some View {
        // Set a tuple urlString (url of the user image) and frameSize is the size of the image / frame displayed
        let (urlString, frameSize): (String, CGFloat) = {
            switch userViewType {
            case .list:
                return (user.picture.thumbnail, 50)
            case .grid:
                return (user.picture.medium, 150)
            case .detail:
                return (user.picture.large, 200)
            }
        }()
        
        // Display user image fetched from url with a progress view during the download time
        AsyncImage(url: URL(string: urlString)) { image in
            image
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: frameSize, height: frameSize)
                .clipShape(Circle())
        } placeholder: {
            ProgressView()
                .frame(width: frameSize, height: frameSize)
                .clipShape(Circle())
        }
        
        // Display user detail in case of view type (list, grid, detail)
        switch userViewType {
        case .list, .detail:
            VStack(alignment: .leading) {
                Text("\(user.name.first) \(user.name.last)")
                    .font(.headline)
                Text("\(user.dob.date)")
                    .font(.subheadline)
            }
        case .grid:
            Text("\(user.name.first) \(user.name.last)")
                .font(.headline)
                .multilineTextAlignment(.center)
        }
    }
    
}

#Preview("list") {
    let mockUser = UserListResponse.User(
        name: .init(title: "Mr", first: "Bob", last: "Leponge"),
        dob: .init(date: "1985-12-17", age: 40),
        picture: .init(
            large: "https://randomuser.me/api/portraits/men/71.jpg",
            medium: "https://randomuser.me/api/portraits/med/men/71.jpg",
            thumbnail: "https://randomuser.me/api/portraits/thumb/men/71.jpg"
        )
    )
    return UserView(userViewType: .list, user: User(user: mockUser))
}

#Preview("grid") {
    let mockUser = UserListResponse.User(
        name: .init(title: "Mr", first: "Bob", last: "Leponge"),
        dob: .init(date: "1985-12-17", age: 40),
        picture: .init(
            large: "https://randomuser.me/api/portraits/men/71.jpg",
            medium: "https://randomuser.me/api/portraits/med/men/71.jpg",
            thumbnail: "https://randomuser.me/api/portraits/thumb/men/71.jpg"
        )
    )
    return UserView(userViewType: .grid, user: User(user: mockUser))
}

#Preview("detail") {
    let mockUser = UserListResponse.User(
        name: .init(title: "Mr", first: "Bob", last: "Leponge"),
        dob: .init(date: "1985-12-17", age: 40),
        picture: .init(
            large: "https://randomuser.me/api/portraits/men/71.jpg",
            medium: "https://randomuser.me/api/portraits/med/men/71.jpg",
            thumbnail: "https://randomuser.me/api/portraits/thumb/men/71.jpg"
        )
    )
    return UserView(userViewType: .detail, user: User(user: mockUser))
}
