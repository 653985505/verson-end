import SwiftUI

extension Color {
    static let campusBlue = Color(red: 0.015, green: 0.46, blue: 0.94)
    static let campusDarkBlue = Color(red: 0.015, green: 0.32, blue: 0.78)
    static let campusSky = Color(red: 0.89, green: 0.95, blue: 1.0)
    static let campusCard = Color(red: 0.945, green: 0.972, blue: 1.0)
    static let campusSecondaryText = Color(red: 0.53, green: 0.59, blue: 0.66)
}

struct CampusNavigationBar: View {
    let title: String
    var showsStar = true
    let onBack: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            Button(action: onBack) {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 23, weight: .regular))
                    Text(title)
                        .font(.system(size: 22, weight: .medium))
                }
                .foregroundStyle(.black)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("返回")

            Spacer()

            if showsStar {
                Image(systemName: "star")
                    .font(.system(size: 22, weight: .light))
            }
            Image(systemName: "paperplane")
                .font(.system(size: 20, weight: .regular))
                .rotationEffect(.degrees(24))
            Rectangle()
                .fill(.black.opacity(0.17))
                .frame(width: 1, height: 21)
            Image(systemName: "circle")
                .font(.system(size: 24, weight: .medium))
        }
        .foregroundStyle(.black)
        .padding(.horizontal, 15)
        .frame(height: 50)
    }
}

struct CampusAvatar: View {
    var size: CGFloat = 50

    var body: some View {
        Image("avatar")
            .resizable()
            .scaledToFill()
            .frame(width: size, height: size)
            .clipShape(Circle())
            .shadow(color: .campusSky.opacity(0.8), radius: 8, y: 3)
            .accessibilityLabel("学生头像")
    }
}

struct TodayBadge: View {
    let checkedIn: Bool

    var body: some View {
        Text(checkedIn ? "今日已打卡" : "今日未打卡")
            .font(.system(size: 11.5))
            .foregroundStyle(checkedIn ? Color.campusBlue : .secondary)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(checkedIn ? Color.campusSky : Color.gray.opacity(0.08))
            .clipShape(Capsule())
    }
}

struct CampusQuestionIcon: View {
    var body: some View {
        Circle()
            .fill(Color.campusBlue)
            .frame(width: 21, height: 21)
            .overlay(Text("?").foregroundStyle(.white).font(.system(size: 14, weight: .bold)))
    }
}

struct CampusAnswerIcon: View {
    var body: some View {
        Circle()
            .fill(Color(red: 1.0, green: 0.72, blue: 0.25))
            .frame(width: 21, height: 21)
            .overlay(Text("•••").foregroundStyle(.white).font(.system(size: 10)))
    }
}
