import SwiftUI

private enum AlipayStage {
    case home, search, results, login
}

private typealias ToastAction = (String) -> Void

struct AlipayFlowView: View {
    @State private var stage = AlipayStage.home
    @State private var query = ""
    @State private var enteredCampus = false
    @State private var toast = ""

    private func showToast(_ message: String = "此入口仅作界面展示") {
        toast = message
        Task { @MainActor in
            try? await Task.sleep(for: .seconds(1.6))
            if toast == message { toast = "" }
        }
    }

    private func search(_ value: String? = nil) {
        query = (value ?? query).trimmingCharacters(in: .whitespacesAndNewlines)
        if query.isEmpty { query = "山东财经大学阳光跑" }
        stage = .results
    }

    var body: some View {
        Group {
            if enteredCampus {
                ContentView(initialPage: 0)
            } else {
                switch stage {
                case .home:
                    AlipayHomeView(
                        openSearch: {
                            query = ""
                            stage = .search
                        },
                        search: search,
                        showToast: showToast
                    )
                case .search:
                    AlipaySearchView(
                        query: $query,
                        onBack: { stage = .home },
                        onSearch: { search() },
                        selectSearch: search,
                        showToast: showToast
                    )
                case .results:
                    AlipayResultsView(
                        query: $query,
                        onBack: { stage = .search },
                        onSearch: { search() },
                        selectSearch: search,
                        openService: { stage = .login },
                        showToast: showToast
                    )
                case .login:
                    AlipayLoginView(
                        onBack: { stage = .results },
                        studentLogin: { enteredCampus = true },
                        showToast: showToast
                    )
                }
            }
        }
        .preferredColorScheme(.light)
        .overlay(alignment: .bottom) {
            if !toast.isEmpty {
                Text(toast)
                    .font(.system(size: 13))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(.black.opacity(0.72), in: RoundedRectangle(cornerRadius: 7))
                    .padding(.bottom, 90)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: toast)
    }
}

private struct AlipayHomeView: View {
    let openSearch: () -> Void
    let search: (String?) -> Void
    let showToast: ToastAction

    private let applications = [
        ("transfer", "转账"), ("yuebao", "余额宝"), ("huabei", "花呗"),
        ("taobao", "淘宝闪购"), ("sesame", "芝麻信用"),
        ("forest", "蚂蚁森林"), ("city", "市民中心"), ("phone", "手机营业厅"),
        ("life", "生活缴费"), ("more", "更多")
    ]
    private let common = [
        ("insurance", "蚂蚁保"), ("school", "高校数字…"), ("pockyt", "PockytShop"),
        ("medical", "医保"), ("flash", "闪动校园…")
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                header
                Image("alipay-banner")
                    .resizable()
                    .scaledToFit()
                    .accessibilityLabel("疯狂碰友节，每日得红包")
                appGrid
                commonCard
                messagesCard
                HStack {
                    Text("为你推荐").font(.system(size: 16, weight: .semibold))
                        .overlay(alignment: .bottom) {
                            Rectangle().fill(Color.blue).frame(width: 24, height: 2).offset(y: 5)
                        }
                    Spacer()
                    Text("闪购 外卖").font(.system(size: 16))
                    Spacer()
                    Text("秒杀 商品").font(.system(size: 16))
                }
                .padding(.horizontal, 28)
                .padding(.vertical, 10)
            }
            .background(Color(red: 0.93, green: 0.95, blue: 0.97))
        }
        .background(Color(red: 0.93, green: 0.95, blue: 0.97))
        .safeAreaInset(edge: .bottom, spacing: 0) { bottomNavigation }
    }

    private var header: some View {
        VStack(spacing: 9) {
            HStack(spacing: 8) {
                Button { showToast() } label: {
                    VStack(alignment: .leading, spacing: 0) {
                        Label("济南", systemImage: "chevron.down")
                            .font(.system(size: 14, weight: .semibold))
                        Text("晴 1°C").font(.system(size: 8)).opacity(0.7)
                    }
                    .foregroundStyle(.white)
                    .frame(width: 54, alignment: .leading)
                }
                Button(action: openSearch) {
                    HStack(spacing: 5) {
                        Image(systemName: "magnifyingglass")
                        Text("支付宝出行优惠").font(.system(size: 13, weight: .semibold))
                            .lineLimit(1)
                        Text("乘车福利")
                            .font(.system(size: 8))
                            .foregroundStyle(Color(red: 0.95, green: 0.45, blue: 0.3))
                            .padding(2)
                            .background(Color(red: 1, green: 0.94, blue: 0.9))
                        Spacer(minLength: 0)
                        Text("搜索")
                            .font(.system(size: 12))
                            .foregroundStyle(Color(red: 0.91, green: 0.55, blue: 0.12))
                            .padding(.leading, 6)
                            .overlay(alignment: .leading) {
                                Rectangle().fill(Color.gray.opacity(0.3)).frame(width: 1, height: 18).offset(x: -3)
                            }
                    }
                    .foregroundStyle(.black)
                    .padding(.horizontal, 10)
                    .frame(height: 35)
                    .background(.white, in: Capsule())
                }
                .accessibilityLabel("搜索山东财经大学阳光跑")
                Button { showToast() } label: {
                    Image(systemName: "plus")
                        .font(.system(size: 17, weight: .medium))
                        .foregroundStyle(.white)
                        .frame(width: 24, height: 24)
                        .overlay(Circle().stroke(.white.opacity(0.75)))
                }
            }
            HStack {
                quickItem("扫一扫", "viewfinder")
                quickItem("收付款", "creditcard")
                quickItem("出行", "location")
                quickItem("卡包", "wallet.pass")
            }
        }
        .padding(.horizontal, 13)
        .padding(.top, 8)
        .padding(.bottom, 4)
        .background(LinearGradient(colors: [Color(red: 1, green: 0.59, blue: 0.02), Color(red: 1, green: 0.78, blue: 0.25)], startPoint: .top, endPoint: .bottom))
    }

    private func quickItem(_ label: String, _ icon: String) -> some View {
        Button { showToast() } label: {
            VStack(spacing: 3) {
                Image(systemName: icon).font(.system(size: 29, weight: .light)).frame(height: 33)
                Text(label).font(.system(size: 13))
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
        }
    }

    private var appGrid: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 0), count: 5), spacing: 10) {
            ForEach(Array(applications.enumerated()), id: \.offset) { _, item in
                AppIconButton(name: item.0, label: item.1, isHuabei: item.0 == "huabei") {
                    item.0 == "more" ? openSearch() : showToast()
                }
            }
        }
        .padding(.horizontal, 5)
        .padding(.vertical, 9)
        .overlay(alignment: .bottom) { pageDots.padding(.bottom, -1) }
    }

    private var commonCard: some View {
        VStack(spacing: 5) {
            HStack {
                Text("常用")
                    .font(.system(size: 11))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 3)
                    .background(Color(red: 0.25, green: 0.59, blue: 0.85))
                Spacer()
                Button(action: openSearch) {
                    Label("全部", systemImage: "chevron.right")
                        .labelStyle(.titleAndIcon)
                        .font(.system(size: 12))
                        .foregroundStyle(.gray)
                }
            }
            .padding(.horizontal, 8)
            HStack(spacing: 0) {
                ForEach(Array(common.enumerated()), id: \.offset) { _, item in
                    AppIconButton(name: "common-\(item.0)", label: item.1, imageSize: 48) {
                        item.0 == "school" ? search("山东财经大学阳光跑") : showToast()
                    }
                }
            }
            pageDots
        }
        .padding(.vertical, 7)
        .background(.white, in: RoundedRectangle(cornerRadius: 9))
        .padding(.horizontal, 8)
        .padding(.bottom, 9)
    }

    private var messagesCard: some View {
        VStack(spacing: 4) {
            HStack {
                Text("最近消息").font(.system(size: 15, weight: .semibold))
                Spacer()
                Text("12条新消息 • ›").font(.system(size: 12)).foregroundStyle(.gray)
            }
            message("医疗健康", "今天的步数有些不一样，你有未领取的健康…", "2小时前", "cross.case.fill")
            message("菜鸟", "你的快递已签收，寄件立减3元", "1天前", "shippingbox.fill")
        }
        .padding(9)
        .background(.white, in: RoundedRectangle(cornerRadius: 9))
        .padding(.horizontal, 8)
    }

    private func message(_ title: String, _ subtitle: String, _ time: String, _ icon: String) -> some View {
        Button { showToast() } label: {
            HStack(spacing: 7) {
                Image(systemName: icon)
                    .foregroundStyle(.white)
                    .frame(width: 25, height: 25)
                    .background(Color(red: 0.2, green: 0.5, blue: 0.8), in: Circle())
                VStack(alignment: .leading, spacing: 3) {
                    Text(title).font(.system(size: 12.5, weight: .medium))
                    Text(subtitle).font(.system(size: 11)).foregroundStyle(.gray).lineLimit(1)
                }
                Spacer(minLength: 2)
                Text(time).font(.system(size: 9)).foregroundStyle(.gray)
            }
            .foregroundStyle(.primary)
            .padding(.vertical, 5)
        }
    }

    private var pageDots: some View {
        HStack(spacing: 4) {
            Capsule().fill(Color(red: 0.14, green: 0.54, blue: 0.82)).frame(width: 12, height: 3)
            Capsule().fill(Color.gray.opacity(0.25)).frame(width: 5, height: 3)
        }
    }

    private var bottomNavigation: some View {
        HStack {
            bottomItem("首页", "a.circle.fill", true)
            bottomItem("理财", "yensign.circle", false)
            bottomItem("视频", "play.rectangle", false)
            bottomItem("消息", "message", false)
            bottomItem("我的", "person", false)
        }
        .padding(.top, 5)
        .padding(.bottom, 3)
        .background(LinearGradient(colors: [Color(red: 0.96, green: 0.94, blue: 1), Color(red: 1, green: 0.94, blue: 0.92)], startPoint: .leading, endPoint: .trailing))
    }

    private func bottomItem(_ title: String, _ icon: String, _ active: Bool) -> some View {
        Button { showToast() } label: {
            VStack(spacing: 1) {
                Image(systemName: icon).font(.system(size: 23))
                Text(title).font(.system(size: 10))
            }
            .foregroundStyle(active ? Color(red: 0.08, green: 0.46, blue: 0.91) : Color.gray)
            .frame(maxWidth: .infinity)
        }
    }
}

private struct AppIconButton: View {
    let name: String
    let label: String
    var isHuabei = false
    var imageSize: CGFloat = 43
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 0) {
                Image("alipay-\(name)")
                    .resizable()
                    .scaledToFit()
                    .frame(width: imageSize, height: imageSize)
                Text(label).font(.system(size: 11.5)).lineLimit(1).minimumScaleFactor(0.75)
                if isHuabei {
                    Text("先享后付").font(.system(size: 8)).foregroundStyle(Color(red: 0.08, green: 0.5, blue: 0.85))
                }
            }
            .foregroundStyle(.primary)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}

private struct AlipaySearchHeader: View {
    @Binding var query: String
    let onBack: () -> Void
    let onSearch: () -> Void
    var autoFocus = false
    var resultMode = false
    @FocusState private var focused: Bool

    var body: some View {
        HStack(spacing: 7) {
            Button(action: onBack) {
                Image(systemName: "chevron.left").font(.system(size: 23, weight: .medium))
            }
            .accessibilityLabel("返回")
            HStack(spacing: 5) {
                Image(systemName: "magnifyingglass").foregroundStyle(.gray)
                TextField("支付宝出行优惠  乘车福利", text: $query)
                    .font(.system(size: 13))
                    .focused($focused)
                    .submitLabel(.search)
                    .onSubmit(onSearch)
                if !query.isEmpty {
                    Button { query = "" } label: {
                        Image(systemName: "xmark.circle.fill").foregroundStyle(.gray.opacity(0.5))
                    }
                    .accessibilityLabel("清空搜索")
                }
            }
            .padding(.horizontal, 9)
            .frame(height: 35)
            .background(.white, in: Capsule())
            .overlay(Capsule().stroke(Color(red: 0.1, green: 0.45, blue: 0.85), lineWidth: 1.5))
            if resultMode {
                Button { } label: { Image(systemName: "ellipsis").font(.system(size: 22)) }
            } else {
                Button("搜索", action: onSearch)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Color(red: 0.05, green: 0.45, blue: 0.85))
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .background(Color(red: 0.88, green: 0.92, blue: 0.98))
        .onAppear {
            if autoFocus {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) { focused = true }
            }
        }
    }
}

private struct AlipaySearchView: View {
    @Binding var query: String
    let onBack: () -> Void
    let onSearch: () -> Void
    let selectSearch: (String?) -> Void
    let showToast: ToastAction
    private let suggestions = ["山财阳光校园跑", "医保缴费", "山东财经大学", "海底捞火锅", "济南医保", "口令红包", "普通话电子证书"]

    var body: some View {
        VStack(spacing: 0) {
            AlipaySearchHeader(query: $query, onBack: onBack, onSearch: onSearch, autoFocus: true)
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    searchSection("搜索历史", "trash") {
                        HStack(spacing: 8) {
                            chip("山东财经大学阳…", value: "山东财经大学阳光跑")
                            chip("山财阳光校园跑", value: "山财阳光校园跑")
                            Image(systemName: "chevron.down").foregroundStyle(.gray)
                        }
                    }
                    searchSection("为你推荐", "arrow.clockwise") {
                        LazyVGrid(columns: [GridItem(.adaptive(minimum: 91), spacing: 6)], alignment: .leading, spacing: 8) {
                            ForEach(suggestions, id: \.self) { item in chip(item, value: item) }
                        }
                    }
                    HStack {
                        Text("今日热搜").font(.system(size: 15, weight: .semibold))
                            .overlay(alignment: .bottom) { Rectangle().fill(.blue).frame(height: 2).offset(y: 5) }
                        Spacer()
                        Text("热映电影").font(.system(size: 13)).foregroundStyle(.gray)
                        Spacer()
                        Text("财经热点").font(.system(size: 13)).foregroundStyle(.gray)
                        Spacer()
                        Text("人气保险").font(.system(size: 13)).foregroundStyle(.gray)
                    }
                    VStack(spacing: 9) {
                        HStack {
                            VStack(alignment: .leading, spacing: 5) {
                                Text("疯狂碰友节").font(.system(size: 15, weight: .semibold))
                                Text("每日得红包周六分一亿  立即参与").font(.system(size: 11)).foregroundStyle(.gray)
                            }
                            Spacer()
                            Text("1亿").font(.system(size: 20, weight: .bold)).foregroundStyle(.white)
                                .frame(width: 48, height: 45).background(.red, in: RoundedRectangle(cornerRadius: 9))
                        }
                        .padding(10)
                        .background(Color(red: 0.94, green: 0.97, blue: 1))
                        hotRow(1, "领优惠·支付宝 热", "天天领红包福利")
                        hotRow(2, "驾照认证 ↑", "60.0万")
                        hotRow(3, "山东财经大学", "24.8万")
                    }
                    .padding(10)
                    .background(.white, in: RoundedRectangle(cornerRadius: 8))
                }
                .padding(12)
            }
        }
        .background(Color(red: 0.93, green: 0.95, blue: 0.97))
        .overlay(alignment: .bottom) {
            Button { showToast("请使用系统键盘输入搜索内容") } label: {
                Label("按住说话", systemImage: "mic")
                    .font(.system(size: 12))
                    .padding(.horizontal, 16).padding(.vertical, 8)
                    .background(.white, in: Capsule())
                    .shadow(radius: 3)
            }
            .padding(.bottom, 16)
        }
    }

    private func searchSection<Content: View>(_ title: String, _ icon: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack {
                Text(title).font(.system(size: 15, weight: .semibold))
                Spacer()
                Image(systemName: icon).foregroundStyle(.gray)
            }
            content()
        }
    }

    private func chip(_ title: String, value: String) -> some View {
        Button { selectSearch(value) } label: {
            Text(title).font(.system(size: 12)).lineLimit(1)
                .padding(.horizontal, 9).padding(.vertical, 5)
                .background(.white, in: RoundedRectangle(cornerRadius: 5))
        }
        .buttonStyle(.plain)
    }

    private func hotRow(_ rank: Int, _ title: String, _ value: String) -> some View {
        HStack(spacing: 8) {
            Text("\(rank)").font(.system(size: 16, weight: .bold)).foregroundStyle(.red)
            Text(title).font(.system(size: 12))
            Spacer()
            Text(value).font(.system(size: 10)).foregroundStyle(.gray)
        }
    }
}

private struct AlipayResultsView: View {
    @Binding var query: String
    let onBack: () -> Void
    let onSearch: () -> Void
    let selectSearch: (String?) -> Void
    let openService: () -> Void
    let showToast: ToastAction
    private let categories = [
        ("全部", "square.grid.2x2"), ("服务", "square.stack"), ("视频", "play.circle"),
        ("生活号", "bubble.left"), ("理财", "yensign.circle"), ("保险", "checkmark.shield"), ("市民", "building.2")
    ]
    private let suggestions = ["青岛理工阳光跑", "阳光校园跑", "乐校通pro", "山财阳光校园跑", "山东传媒校园跑", "德州学院阳光跑"]

    var body: some View {
        VStack(spacing: 0) {
            AlipaySearchHeader(query: $query, onBack: onBack, onSearch: onSearch, resultMode: true)
            HStack(spacing: 0) {
                ForEach(Array(categories.enumerated()), id: \.offset) { index, item in
                    Button { index == 0 ? () : showToast() } label: {
                        VStack(spacing: 3) {
                            Image(systemName: item.1).font(.system(size: 19))
                            Text(item.0).font(.system(size: 12))
                            Rectangle().fill(index == 0 ? Color.blue : .clear).frame(height: 3).padding(.top, 3)
                        }
                        .foregroundStyle(index == 0 ? Color(red: 0.05, green: 0.46, blue: 0.85) : .primary)
                        .frame(maxWidth: .infinity)
                    }
                }
            }
            .padding(.vertical, 4)
            .background(Color(red: 0.9, green: 0.94, blue: 0.98))
            ScrollView {
                VStack(spacing: 8) {
                    VStack(alignment: .leading, spacing: 9) {
                        Label("服务", systemImage: "chevron.right").font(.system(size: 15, weight: .semibold))
                        Divider()
                        Button(action: openService) {
                            HStack(alignment: .top, spacing: 10) {
                                Text("校").font(.system(size: 20)).foregroundStyle(.gray.opacity(0.3))
                                    .frame(width: 48, height: 48).background(Color.gray.opacity(0.08), in: Circle())
                                VStack(alignment: .leading, spacing: 5) {
                                    HStack(spacing: 4) {
                                        Text("山东财经大学阳光跑").font(.system(size: 16, weight: .semibold))
                                        Text("经常使用").font(.system(size: 9)).foregroundStyle(.gray)
                                            .padding(2).overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.gray.opacity(0.4)))
                                    }
                                    Text("为学校新增阳光跑小程序，帮助学校提供一个数…")
                                        .font(.system(size: 12)).foregroundStyle(.gray).lineLimit(1)
                                    HStack {
                                        Text("山东宝利坤体育科技有限公司").font(.system(size: 10)).foregroundStyle(.gray)
                                        Spacer()
                                        Text("1万+人最近使用").font(.system(size: 10)).foregroundStyle(Color(red: 0.1, green: 0.5, blue: 0.8))
                                    }
                                }
                            }
                            .foregroundStyle(.primary)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("山东财经大学阳光跑服务")
                    }
                    .padding(9)
                    .background(.white, in: RoundedRectangle(cornerRadius: 9))
                    VStack(alignment: .leading, spacing: 10) {
                        Text("大家都在搜").font(.system(size: 15, weight: .semibold))
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 6) {
                            ForEach(suggestions, id: \.self) { item in
                                Button { selectSearch(item) } label: {
                                    Text(item).font(.system(size: 12)).frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(.horizontal, 10).padding(.vertical, 8)
                                        .background(Color(red: 0.94, green: 0.96, blue: 0.98))
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    .padding(9)
                    .background(.white, in: RoundedRectangle(cornerRadius: 9))
                }
                .padding(8)
            }
        }
        .background(Color(red: 0.93, green: 0.95, blue: 0.97))
        .overlay(alignment: .bottomTrailing) {
            Button { showToast() } label: {
                Image(systemName: "list.clipboard").font(.system(size: 23)).foregroundStyle(Color(red: 0.05, green: 0.5, blue: 0.75))
                    .frame(width: 43, height: 43).background(.white, in: Circle()).shadow(radius: 3)
            }
            .padding(.trailing, 22).padding(.bottom, 110)
        }
    }
}

private struct AlipayLoginView: View {
    let onBack: () -> Void
    let studentLogin: () -> Void
    let showToast: ToastAction

    var body: some View {
        ZStack {
            LinearGradient(stops: [
                .init(color: Color(red: 0.81, green: 0.89, blue: 0.98), location: 0),
                .init(color: Color(red: 0.81, green: 0.89, blue: 0.98), location: 0.075),
                .init(color: Color(red: 0.48, green: 0.73, blue: 0.25), location: 0.075),
                .init(color: Color(red: 0.48, green: 0.73, blue: 0.25), location: 1)
            ], startPoint: .top, endPoint: .bottom).ignoresSafeArea()
            VStack(spacing: 0) {
                Image("alipay-login-bg")
                    .resizable()
                    .scaledToFit()
                    .padding(.top, 50)
                Spacer()
            }
            VStack {
                HStack {
                    Button(action: onBack) {
                        Image(systemName: "chevron.left").font(.system(size: 24, weight: .medium))
                    }
                    Spacer()
                    Image(systemName: "star").font(.system(size: 21))
                    HStack(spacing: 12) {
                        Image(systemName: "ellipsis")
                        Image(systemName: "circle")
                    }
                    .padding(.horizontal, 12).padding(.vertical, 6)
                    .background(.white.opacity(0.65), in: Capsule())
                }
                .foregroundStyle(.black)
                .padding(.horizontal, 15)
                Spacer()
                VStack(spacing: 13) {
                    Button("学生登录", action: studentLogin)
                        .buttonStyle(LoginButtonStyle())
                        .accessibilityLabel("学生登录")
                    Button("监督员登录") { showToast("请使用学生登录进入运动首页") }
                        .buttonStyle(LoginButtonStyle())
                }
                .padding(.horizontal, 12)
                .padding(.bottom, 55)
            }
        }
    }
}

private struct LoginButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 18))
            .foregroundStyle(Color(red: 0.13, green: 0.46, blue: 0.54))
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(.white, in: Capsule())
            .opacity(configuration.isPressed ? 0.75 : 1)
    }
}

#Preview {
    AlipayFlowView()
}
