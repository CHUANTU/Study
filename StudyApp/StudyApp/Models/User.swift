import Foundation

struct User: Identifiable, Codable {
    let id: String
    let name: String
    let email: String
    let avatarURL: URL?

    var displayName: String {
        name.isEmpty ? "用户" : name
    }
}

// MARK: - 示例数据
extension User {
    static let preview = User(
        id: "preview-1",
        name: "预览用户",
        email: "preview@example.com",
        avatarURL: nil
    )
}
