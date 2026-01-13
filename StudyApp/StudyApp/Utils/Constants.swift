import Foundation

enum Constants {
    enum API {
        static let baseURL = "https://api.example.com/v1"
        static let timeout: TimeInterval = 30
    }

    enum App {
        static let appName = "StudyApp"
        static let version = "1.0.0"
        static let buildNumber = "1"
    }

    enum UserDefaults {
        static let isFirstLaunch = "isFirstLaunch"
        static let userToken = "userToken"
        static let userId = "userId"
    }

    enum Notifications {
        static let userDidLogin = Notification.Name("userDidLogin")
        static let userDidLogout = Notification.Name("userDidLogout")
        static let dataDidUpdate = Notification.Name("dataDidUpdate")
    }
}
