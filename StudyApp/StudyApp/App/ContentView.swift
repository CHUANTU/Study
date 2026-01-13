import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("首页", systemImage: "house.fill")
                }

            Text("探索")
                .tabItem {
                    Label("探索", systemImage: "magnifyingglass")
                }

            Text("我的")
                .tabItem {
                    Label("我的", systemImage: "person.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}
