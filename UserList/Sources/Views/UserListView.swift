import SwiftUI

struct UserListView: View {

    // TODO: - The property should be declared in the viewModel
    @ObservedObject var viewModel: UserListViewModel

    var body: some View {
        NavigationView {
            VStack {

                if !viewModel.isGridView {
                    UserListSmallView(viewModel: viewModel)
                } else {
                    UserListGridView(viewModel: viewModel)
                }
            }
            .navigationTitle("Users")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Picker(selection: $viewModel.isGridView, label: Text("Display")) {
                        Image(systemName: "rectangle.grid.1x2.fill")
                            .tag(true)
                            .accessibilityLabel(Text("Grid view"))
                        Image(systemName: "list.bullet")
                            .tag(false)
                            .accessibilityLabel(Text("List view"))
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
            }
        }
        .task {
            await viewModel.fetchUsers()
        }
    }


}

struct UserListView_Previews: PreviewProvider {
    static var previews: some View {
        UserListView(
            viewModel: UserListViewModel(
                repository: UserListRepository()
            )
        )
    }
}
