import SwiftUI

struct ContentView: View {
    // 0 是“运动首页”，1 是“跑步详情”；默认打开详情，右滑返回首页。
    @State private var selectedPage = 1
    @State private var records = RunRecord.samples
    @State private var checkedIn = false

    init(initialPage: Int = 1) {
        _selectedPage = State(initialValue: initialPage)
    }

    var body: some View {
        TabView(selection: $selectedPage) {
            ExerciseHomeView(
                records: $records,
                checkedIn: $checkedIn,
                openDetail: { selectedPage = 1 }
            )
            .tag(0)

            RunningDetailView(
                records: $records,
                checkedIn: $checkedIn,
                openHome: { selectedPage = 0 }
            )
            .tag(1)
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .background(Color.white)
        .preferredColorScheme(.light)
    }
}

#Preview {
    ContentView()
}
