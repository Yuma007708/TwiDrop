import Foundation

/// クラッシュ・エラー送信（Sentry）の設定値。SDK に依存しない純粋な値にしてあるので
/// Linux 上の CI でもテストできる。実際の `SentrySDK.start` はアプリ側（`CrashReporting.swift`）が行う。
///
/// ツイート URL・本文・保存した画像や動画といったユーザーの操作内容は送らない。
public struct CrashReportingSettings: Equatable, Sendable {
    /// Sentry プロジェクト twidrop の DSN（公開値）。
    public static let dsn = "https://237ce58631f72f0edc49477c35477a7d@o4512583756742656.ingest.us.sentry.io/4512585759588352"

    public var sendDefaultPii = false
    public var attachScreenshot = false
    public var attachViewHierarchy = false
    public var sessionReplaySessionSampleRate: Float = 0
    public var sessionReplayOnErrorSampleRate: Float = 0
    /// 通信の URL（ツイート URL を含む）を記録しない。
    public var enableNetworkBreadcrumbs = false
    public var enableNetworkTracking = false
    public var tracesSampleRate = 0.1
    public var enableLogs = true

    public static let standard = CrashReportingSettings()

    /// DEBUG ビルドでは送信しない。DSN が空でも起動しない。
    public static func shouldStart(isDebugBuild: Bool, dsn: String) -> Bool {
        !isDebugBuild && !dsn.isEmpty
    }
}
