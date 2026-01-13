import Foundation
import SwiftUI

@MainActor
class HomeViewModel: ObservableObject {
    @Published var currentUser: User?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let networkService = NetworkService.shared

    func loadUserData() {
        // 模拟加载用户数据
        isLoading = true

        // 这里可以替换为真实的网络请求
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            self?.currentUser = User(
                id: "1",
                name: "学习者",
                email: "user@example.com",
                avatarURL: nil
            )
            self?.isLoading = false
        }
    }

    func refreshData() async {
        isLoading = true
        defer { isLoading = false }

        // 实现数据刷新逻辑
        do {
            // 示例：从网络获取数据
            // let data = try await networkService.fetchData(from: endpoint)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
