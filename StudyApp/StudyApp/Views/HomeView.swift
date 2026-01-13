import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // 欢迎卡片
                    WelcomeCard(userName: viewModel.currentUser?.name ?? "用户")

                    // 功能入口
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        FeatureCard(title: "学习计划", icon: "calendar", color: .blue)
                        FeatureCard(title: "课程中心", icon: "book.fill", color: .green)
                        FeatureCard(title: "练习题库", icon: "pencil.and.list.clipboard", color: .orange)
                        FeatureCard(title: "学习统计", icon: "chart.bar.fill", color: .purple)
                    }
                    .padding(.horizontal)

                    Spacer()
                }
            }
            .navigationTitle("StudyApp")
            .onAppear {
                viewModel.loadUserData()
            }
        }
    }
}

// MARK: - 欢迎卡片
struct WelcomeCard: View {
    let userName: String

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text("你好，\(userName)")
                    .font(.title2)
                    .fontWeight(.bold)
                Text("今天想学点什么？")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            Spacer()
            Image(systemName: "graduationcap.fill")
                .font(.system(size: 40))
                .foregroundColor(.blue)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

// MARK: - 功能卡片
struct FeatureCard: View {
    let title: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 32))
                .foregroundColor(color)
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#Preview {
    HomeView()
}
