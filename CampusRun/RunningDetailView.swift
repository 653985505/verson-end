import SwiftUI

struct RunningDetailView: View {
    @Binding var records: [RunRecord]
    @Binding var checkedIn: Bool
    let openHome: () -> Void

    private var summary: RunSummary {
        RunSummary(records: records)
    }

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                detailHeader

                HStack(spacing: 11) {
                    CampusAvatar()
                    Text("王一安")
                        .font(.system(size: 20))
                    Spacer()
                    HStack(spacing: 2) {
                        Text("跑步计划")
                        Image(systemName: "chevron.right")
                    }
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 16)
                .frame(height: 60)

                HStack {
                    Text("2025级")
                        .font(.system(size: 18))
                    Spacer()
                    TodayBadge(checkedIn: checkedIn)
                }
                .padding(.horizontal, 16)
                .padding(.top, 10)

                HStack(spacing: 11) {
                    Text("51次")
                        .font(.system(size: 38))
                        .tracking(-1.2)
                    Text("单次不少于2公里")
                        .font(.system(size: 12.5))
                        .foregroundStyle(.secondary)
                    Spacer()
                    HStack(spacing: 2) {
                        Text("计划详情")
                        Image(systemName: "chevron.right")
                    }
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)

                Text("2026~2027第一学期大二大三")
                    .font(.system(size: 15))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                    .padding(.top, 5)

                Text("跑步统计")
                    .font(.system(size: 20, weight: .semibold))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                    .padding(.top, 20)
                    .padding(.bottom, 14)

                HStack(spacing: 5) {
                    StatView(title: "打卡总次数", value: "\(summary.count)", unit: "次")
                    StatView(title: "已跑总公里数", value: summary.distance, unit: "km")
                    StatView(title: "已跑总时长", value: summary.duration, unit: "")
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 17)

                ForEach(records) { record in
                    RunRecordCard(record: record)
                        .padding(.horizontal, 13)
                        .padding(.bottom, 11)
                }
            }
            .padding(.bottom, 12)
        }
        .scrollIndicators(.hidden)
        .background(.white)
        .safeAreaInset(edge: .bottom) {
            Button(action: checkIn) {
                Text(checkedIn ? "已打卡" : "打卡")
                    .font(.system(size: 20))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                    .background(
                        LinearGradient(
                            colors: checkedIn ? [.green] : [.campusBlue, .campusDarkBlue],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .clipShape(Capsule())
                    .padding(.horizontal, 14)
            }
            .disabled(checkedIn)
            .padding(.top, 10)
            .padding(.bottom, 12)
            .background(.white.opacity(0.97))
            .accessibilityIdentifier("checkInButton")
        }
    }

    private var detailHeader: some View {
        ZStack(alignment: .topLeading) {
            LinearGradient(
                colors: [Color(red: 0.90, green: 0.957, blue: 1.0), .white],
                startPoint: .top,
                endPoint: .bottom
            )

            HStack {
                Spacer()
                Image("runner")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 153, height: 153)
                    .mask(
                        LinearGradient(
                            stops: [
                                .init(color: .clear, location: 0),
                                .init(color: .black, location: 0.18),
                                .init(color: .black, location: 1)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .accessibilityHidden(true)
            }

            VStack(alignment: .leading, spacing: 0) {
                CampusNavigationBar(title: "跑步详情", onBack: openHome)
                HStack(spacing: 7) {
                    Circle()
                        .fill(Color.campusBlue)
                        .frame(width: 19, height: 19)
                        .overlay(
                            Image(systemName: "figure.run")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundStyle(.white)
                        )
                    Text("运动打卡")
                        .font(.system(size: 15))
                        .foregroundStyle(.black)
                }
                .padding(.leading, 16)
                .padding(.top, 11)
            }
            .zIndex(2)
        }
        .frame(height: 139)
        .clipped()
    }

    private func checkIn() {
        guard !checkedIn else { return }
        withAnimation(.easeInOut(duration: 0.25)) {
            checkedIn = true
            records.insert(.checkIn, at: 0)
        }
    }
}

private struct StatView: View {
    let title: String
    let value: String
    let unit: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 11.5))
                .foregroundStyle(Color.campusSecondaryText)
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text(value)
                    .font(.system(size: unit.isEmpty ? 20.5 : 24, weight: .medium))
                if !unit.isEmpty {
                    Text(unit)
                        .font(.system(size: 12))
                }
            }
            .foregroundStyle(.black)
            .lineLimit(1)
            .minimumScaleFactor(0.72)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct RunRecordCard: View {
    let record: RunRecord

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                HStack(spacing: 2) {
                    Text(record.distance)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 16, weight: .regular))
                        .foregroundStyle(Color.gray)
                }
                .font(.system(size: 18))
                .foregroundStyle(.black)

                Spacer()

                Text("打卡成功")
                    .font(.system(size: 11))
                    .foregroundStyle(Color.campusBlue)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color.campusSky)
                    .clipShape(Capsule())
            }

            Text("\(record.duration) | \(record.pace) | \(record.cadence)")
                .font(.system(size: 10.5))
                .foregroundStyle(Color.campusSecondaryText)
                .lineLimit(1)
                .minimumScaleFactor(0.85)
                .padding(.top, 7)

            Text(record.date)
                .font(.system(size: 11.5))
                .foregroundStyle(Color.campusSecondaryText)
                .padding(.top, 5)
        }
        .padding(.horizontal, 14)
        .padding(.top, 13)
        .padding(.bottom, 12)
        .background(
            LinearGradient(
                colors: [.campusCard, Color(red: 0.984, green: 0.992, blue: 1.0)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(record.date)，\(record.distance)，\(record.duration)，打卡成功")
    }
}

#Preview {
    RunningDetailView(
        records: .constant(RunRecord.samples),
        checkedIn: .constant(false),
        openHome: {}
    )
}
