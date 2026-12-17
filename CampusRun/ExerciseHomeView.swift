import SwiftUI

private let exerciseTips = [
    "保持运动工具的页面在前台运行。",
    "尽量不要切换到其它应用。如果一定要切换，则可在使用其他应用后尽快切回到运动打卡页面。",
    "尽量不锁屏。如要锁屏，建议使用运动工具页面左下角的锁屏功能，不要用手机自带的锁屏工具。",
    "手机保证电量充足，不要打开省电模式。",
    "尽量不要开太多应用，避免运动打卡的进程被系统终止。",
    "运动结束之后，一定要记得按“结束”按钮。"
]

struct ExerciseHomeView: View {
    @Binding var records: [RunRecord]
    @Binding var checkedIn: Bool
    let openDetail: () -> Void
    @State private var showFeedback = false

    private var monthlyCount: Int {
        records.filter { $0.date.hasPrefix("2026-12") }.count
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                homeHeader

                HStack(spacing: 12) {
                    CampusAvatar(size: 48)
                    Text("王**")
                        .font(.system(size: 20))
                    Image(systemName: "chevron.right")
                        .font(.system(size: 17, weight: .regular))
                        .padding(.leading, -5)
                    Spacer()
                }
                .padding(.horizontal, 17)
                .frame(height: 63)
                .background(.white)

                exerciseCard
                    .padding(.horizontal, 16)

                Image("home-ad")
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 2))
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                    .accessibilityLabel("千问应用广告")

                HStack(spacing: 11) {
                    Rectangle().fill(.gray.opacity(0.3)).frame(width: 18, height: 1)
                    Text("使用小贴士")
                        .font(.system(size: 18))
                    Rectangle().fill(.gray.opacity(0.3)).frame(width: 18, height: 1)
                }
                .padding(.top, 19)
                .padding(.bottom, 17)

                tipsContent
                    .padding(.horizontal, 17)

                Button("问题反馈") {
                    showFeedback = true
                }
                .font(.system(size: 14))
                .foregroundStyle(Color.campusBlue)
                .padding(.top, 28)
                .padding(.bottom, 40)
            }
        }
        .scrollIndicators(.hidden)
        .background(.white)
        .alert("问题反馈", isPresented: $showFeedback) {
            Button("知道了", role: .cancel) {}
        } message: {
            Text("请联系体育老师或学校管理员")
        }
    }

    private var homeHeader: some View {
        ZStack(alignment: .topLeading) {
            LinearGradient(
                colors: [Color(red: 0.89, green: 0.953, blue: 1.0), .white],
                startPoint: .top,
                endPoint: .bottom
            )

            VStack(alignment: .leading, spacing: 0) {
                CampusNavigationBar(title: "运动首页", onBack: openDetail)
                Text("山东财经大学")
                    .font(.system(size: 29, weight: .heavy))
                    .italic()
                    .tracking(-1.1)
                    .foregroundStyle(Color.campusDarkBlue)
                    .padding(.leading, 17)
                    .padding(.top, 7)
            }
            .zIndex(2)

            HStack {
                Spacer()
                Image("graduation")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 196, height: 82)
                    .padding(.top, 48)
                    .offset(x: 4)
                    .accessibilityLabel("学士帽与毕业证书")
            }
        }
        .frame(height: 135)
        .clipped()
    }

    private var exerciseCard: some View {
        ZStack(alignment: .topTrailing) {
            VStack(alignment: .leading, spacing: 0) {
                Text("运动打卡")
                    .font(.system(size: 22))
                    .padding(.top, 1)
                    .padding(.bottom, 5)

                Text("本月总计完成 \(monthlyCount) 次")
                    .font(.system(size: 13))
                    .foregroundStyle(Color.campusSecondaryText)
                    .padding(.bottom, 11)

                HStack(spacing: 10) {
                    Button("去运动", action: openDetail)
                        .font(.system(size: 13))
                        .foregroundStyle(.white)
                        .frame(width: 69, height: 31)
                        .background(Color.campusBlue)
                        .clipShape(Capsule())
                        .accessibilityIdentifier("goExerciseButton")

                    ForEach(1...7, id: \.self) { day in
                        Text("+")
                            .font(.system(size: 21, weight: .light))
                            .foregroundStyle(.white.opacity(0.9))
                            .frame(maxWidth: .infinity)
                            .frame(height: 27)
                            .background(Circle().fill(Color(red: 0.72, green: 0.81, blue: 0.95).opacity(0.8)))
                            .accessibilityLabel("第 \(day) 次打卡")
                    }
                }
                .frame(height: 31)
            }
            .padding(.horizontal, 14)
            .padding(.top, 12)
            .padding(.bottom, 14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                LinearGradient(
                    colors: [Color(red: 0.98, green: 0.984, blue: 1.0), .campusSky],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(UnevenRoundedRectangle(bottomLeadingRadius: 17, bottomTrailingRadius: 17))

            Text(checkedIn ? "已打卡" : "未打卡")
                .font(.system(size: 12))
                .foregroundStyle(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(checkedIn ? Color.green : Color.campusBlue)
                .clipShape(UnevenRoundedRectangle(bottomLeadingRadius: 11))
        }
    }

    private var tipsContent: some View {
        VStack(alignment: .leading, spacing: 28) {
            VStack(alignment: .leading, spacing: 13) {
                question("使用运动打卡工具时，需要注意的事项有哪些？")

                HStack(alignment: .top, spacing: 10) {
                    CampusAnswerIcon()
                    VStack(alignment: .leading, spacing: 2) {
                        ForEach(Array(exerciseTips.enumerated()), id: \.offset) { index, tip in
                            Text("\(index + 1). \(tip)")
                        }
                        Text("以上注意事项能最大程度的减小跑步进程被手机系统终止的概率，避免出现统计不准确的情况。")
                            .padding(.top, 3)
                    }
                    .font(.system(size: 13))
                    .foregroundStyle(Color.campusSecondaryText)
                    .lineSpacing(5)
                }
            }

            VStack(alignment: .leading, spacing: 13) {
                question("如果学生信息不正确怎么办？")
                answer("请和您的老师沟通，让您的老师进行信息的修改。")
            }

            VStack(alignment: .leading, spacing: 13) {
                question("每位同学每天打卡有何限制？")
                answer("若跑步计划是按次数，当天打卡成功次数不大于单日最高次数；若跑步计划是按公里数，当天打卡成功的里程不大于单日最高里程。")
            }
        }
    }

    private func question(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            CampusQuestionIcon()
            Text(text)
                .font(.system(size: 15, weight: .medium))
                .lineSpacing(4)
        }
    }

    private func answer(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            CampusAnswerIcon()
            Text(text)
                .font(.system(size: 13))
                .foregroundStyle(Color.campusSecondaryText)
                .lineSpacing(5)
        }
    }
}

#Preview {
    ExerciseHomeView(
        records: .constant(RunRecord.samples),
        checkedIn: .constant(false),
        openDetail: {}
    )
}
