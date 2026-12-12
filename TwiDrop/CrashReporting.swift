import Foundation
import Sentry
import TwiDropKit

/// クラッシュ・エラー・簡易トレース・ログを Sentry へ送る。DEBUG ビルドでは送信しない。
/// 設定値（個人情報を送らない指定など）は `CrashReportingSettings` に集約してある。
enum CrashReporting {
    static func configure() {
        #if DEBUG
        let isDebugBuild = true
        #else
        let isDebugBuild = false
        #endif
        guard CrashReportingSettings.shouldStart(isDebugBuild: isDebugBuild,
                                                 dsn: CrashReportingSettings.dsn) else { return }

        let settings = CrashReportingSettings.standard
        SentrySDK.start { options in
            options.dsn = CrashReportingSettings.dsn
            options.sendDefaultPii = settings.sendDefaultPii
            options.attachScreenshot = settings.attachScreenshot
            options.attachViewHierarchy = settings.attachViewHierarchy
            options.sessionReplay.sessionSampleRate = settings.sessionReplaySessionSampleRate
            options.sessionReplay.onErrorSampleRate = settings.sessionReplayOnErrorSampleRate
            options.enableNetworkBreadcrumbs = settings.enableNetworkBreadcrumbs
            options.enableNetworkTracking = settings.enableNetworkTracking
            options.tracesSampleRate = NSNumber(value: settings.tracesSampleRate)
            options.enableLogs = settings.enableLogs
        }
    }
}
