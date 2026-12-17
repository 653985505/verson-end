import Foundation

struct RunRecord: Identifiable, Equatable {
    let id: String
    let distanceKm: Double
    let durationSeconds: Int
    let cadenceValue: Int
    let date: String

    var distance: String {
        String(format: "%.2f公里", distanceKm)
    }

    var duration: String {
        Self.formatDuration(durationSeconds)
    }

    var pace: String {
        let secondsPerKilometer = Int((Double(durationSeconds) / distanceKm).rounded())
        return String(format: "%d'%02d\"min/km", secondsPerKilometer / 60, secondsPerKilometer % 60)
    }

    var cadence: String {
        "\(cadenceValue)步/分"
    }

    static func formatDuration(_ totalSeconds: Int) -> String {
        String(format: "%02d:%02d:%02d", totalSeconds / 3600, totalSeconds % 3600 / 60, totalSeconds % 60)
    }

    // 2026-09-06 至 2026-12-08 的 51 条模拟记录，按日期倒序展示。
    static let samples: [RunRecord] = [
        RunRecord(id: "20261208071632", distanceKm: 2.36, durationSeconds: 798, cadenceValue: 162, date: "2026-12-08 07:16:32"),
        RunRecord(id: "20261207201043", distanceKm: 2.18, durationSeconds: 706, cadenceValue: 165, date: "2026-12-07 20:10:43"),
        RunRecord(id: "20261205183453", distanceKm: 2.50, durationSeconds: 842, cadenceValue: 159, date: "2026-12-05 18:34:53"),
        RunRecord(id: "20261203202814", distanceKm: 2.79, durationSeconds: 926, cadenceValue: 157, date: "2026-12-03 20:28:14"),
        RunRecord(id: "20261202064139", distanceKm: 2.71, durationSeconds: 935, cadenceValue: 173, date: "2026-12-02 06:41:39"),
        RunRecord(id: "20261129062523", distanceKm: 2.32, durationSeconds: 789, cadenceValue: 172, date: "2026-11-29 06:25:23"),
        RunRecord(id: "20261127170845", distanceKm: 2.10, durationSeconds: 724, cadenceValue: 160, date: "2026-11-27 17:08:45"),
        RunRecord(id: "20261125182849", distanceKm: 2.40, durationSeconds: 878, cadenceValue: 176, date: "2026-11-25 18:28:49"),
        RunRecord(id: "20261124190311", distanceKm: 2.38, durationSeconds: 850, cadenceValue: 175, date: "2026-11-24 19:03:11"),
        RunRecord(id: "20261122060952", distanceKm: 2.05, durationSeconds: 683, cadenceValue: 160, date: "2026-11-22 06:09:52"),
        RunRecord(id: "20261120182616", distanceKm: 2.23, durationSeconds: 816, cadenceValue: 159, date: "2026-11-20 18:26:16"),
        RunRecord(id: "20261117075926", distanceKm: 2.30, durationSeconds: 757, cadenceValue: 174, date: "2026-11-17 07:59:26"),
        RunRecord(id: "20261116171747", distanceKm: 2.39, durationSeconds: 820, cadenceValue: 158, date: "2026-11-16 17:17:47"),
        RunRecord(id: "20261114184620", distanceKm: 2.85, durationSeconds: 898, cadenceValue: 173, date: "2026-11-14 18:46:20"),
        RunRecord(id: "20261112171708", distanceKm: 2.31, durationSeconds: 730, cadenceValue: 159, date: "2026-11-12 17:17:08"),
        RunRecord(id: "20261111193730", distanceKm: 2.50, durationSeconds: 908, cadenceValue: 161, date: "2026-11-11 19:37:30"),
        RunRecord(id: "20261109174437", distanceKm: 2.41, durationSeconds: 774, cadenceValue: 167, date: "2026-11-09 17:44:37"),
        RunRecord(id: "20261107203618", distanceKm: 2.59, durationSeconds: 883, cadenceValue: 169, date: "2026-11-07 20:36:18"),
        RunRecord(id: "20261104204151", distanceKm: 2.90, durationSeconds: 1000, cadenceValue: 175, date: "2026-11-04 20:41:51"),
        RunRecord(id: "20261103190500", distanceKm: 2.18, durationSeconds: 698, cadenceValue: 158, date: "2026-11-03 19:05:00"),
        RunRecord(id: "20261101183023", distanceKm: 2.97, durationSeconds: 998, cadenceValue: 164, date: "2026-11-01 18:30:23"),
        RunRecord(id: "20261030201858", distanceKm: 2.05, durationSeconds: 668, cadenceValue: 156, date: "2026-10-30 20:18:58"),
        RunRecord(id: "20261029181109", distanceKm: 2.38, durationSeconds: 807, cadenceValue: 159, date: "2026-10-29 18:11:09"),
        RunRecord(id: "20261027170951", distanceKm: 2.43, durationSeconds: 836, cadenceValue: 154, date: "2026-10-27 17:09:51"),
        RunRecord(id: "20261025184551", distanceKm: 2.25, durationSeconds: 814, cadenceValue: 173, date: "2026-10-25 18:45:51"),
        RunRecord(id: "20261022182950", distanceKm: 2.62, durationSeconds: 844, cadenceValue: 163, date: "2026-10-22 18:29:50"),
        RunRecord(id: "20261021071532", distanceKm: 2.79, durationSeconds: 988, cadenceValue: 168, date: "2026-10-21 07:15:32"),
        RunRecord(id: "20261019201007", distanceKm: 2.21, durationSeconds: 705, cadenceValue: 160, date: "2026-10-19 20:10:07"),
        RunRecord(id: "20261017181201", distanceKm: 2.62, durationSeconds: 865, cadenceValue: 156, date: "2026-10-17 18:12:01"),
        RunRecord(id: "20261016181509", distanceKm: 2.90, durationSeconds: 969, cadenceValue: 165, date: "2026-10-16 18:15:09"),
        RunRecord(id: "20261014181043", distanceKm: 3.00, durationSeconds: 1020, cadenceValue: 173, date: "2026-10-14 18:10:43"),
        RunRecord(id: "20261012074044", distanceKm: 2.84, durationSeconds: 994, cadenceValue: 175, date: "2026-10-12 07:40:44"),
        RunRecord(id: "20261009171211", distanceKm: 2.82, durationSeconds: 1026, cadenceValue: 171, date: "2026-10-09 17:12:11"),
        RunRecord(id: "20261008175738", distanceKm: 2.38, durationSeconds: 857, cadenceValue: 169, date: "2026-10-08 17:57:38"),
        RunRecord(id: "20261006190951", distanceKm: 2.80, durationSeconds: 876, cadenceValue: 154, date: "2026-10-06 19:09:51"),
        RunRecord(id: "20261004202040", distanceKm: 2.52, durationSeconds: 892, cadenceValue: 161, date: "2026-10-04 20:20:40"),
        RunRecord(id: "20261003204229", distanceKm: 2.21, durationSeconds: 767, cadenceValue: 154, date: "2026-10-03 20:42:29"),
        RunRecord(id: "20261001062915", distanceKm: 2.37, durationSeconds: 865, cadenceValue: 166, date: "2026-10-01 06:29:15"),
        RunRecord(id: "20260929171549", distanceKm: 2.52, durationSeconds: 890, cadenceValue: 166, date: "2026-09-29 17:15:49"),
        RunRecord(id: "20260926181105", distanceKm: 2.21, durationSeconds: 729, cadenceValue: 159, date: "2026-09-26 18:11:05"),
        RunRecord(id: "20260925191240", distanceKm: 2.67, durationSeconds: 886, cadenceValue: 158, date: "2026-09-25 19:12:40"),
        RunRecord(id: "20260923192259", distanceKm: 2.90, durationSeconds: 998, cadenceValue: 159, date: "2026-09-23 19:22:59"),
        RunRecord(id: "20260921064443", distanceKm: 2.51, durationSeconds: 788, cadenceValue: 172, date: "2026-09-21 06:44:43"),
        RunRecord(id: "20260920194617", distanceKm: 2.48, durationSeconds: 813, cadenceValue: 170, date: "2026-09-20 19:46:17"),
        RunRecord(id: "20260918184609", distanceKm: 2.37, durationSeconds: 749, cadenceValue: 164, date: "2026-09-18 18:46:09"),
        RunRecord(id: "20260916202729", distanceKm: 2.18, durationSeconds: 756, cadenceValue: 154, date: "2026-09-16 20:27:29"),
        RunRecord(id: "20260913200137", distanceKm: 2.07, durationSeconds: 758, cadenceValue: 172, date: "2026-09-13 20:01:37"),
        RunRecord(id: "20260912070341", distanceKm: 2.26, durationSeconds: 746, cadenceValue: 174, date: "2026-09-12 07:03:41"),
        RunRecord(id: "20260910195720", distanceKm: 2.77, durationSeconds: 1008, cadenceValue: 163, date: "2026-09-10 19:57:20"),
        RunRecord(id: "20260908072524", distanceKm: 2.47, durationSeconds: 783, cadenceValue: 162, date: "2026-09-08 07:25:24"),
        RunRecord(id: "20260906064809", distanceKm: 3.01, durationSeconds: 984, cadenceValue: 157, date: "2026-09-06 06:48:09")
    ]

    static let checkIn = RunRecord(
        id: "20261208115100",
        distanceKm: 2.00,
        durationSeconds: 726,
        cadenceValue: 158,
        date: "2026-12-08 11:51:00"
    )
}

struct RunSummary: Equatable {
    let count: Int
    let distance: String
    let duration: String

    init(records: [RunRecord]) {
        count = records.count
        let totalKilometers = records.reduce(0) { $0 + $1.distanceKm }
        let totalSeconds = records.reduce(0) { $0 + $1.durationSeconds }
        distance = String(format: "%.2f", totalKilometers)
        duration = RunRecord.formatDuration(totalSeconds)
    }
}
