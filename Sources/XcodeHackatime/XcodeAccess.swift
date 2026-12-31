import ApplicationServices

/// what the user's Accessibility grant lets this process do with Xcode.
/// macOS 27.3 can grant access per app, and AXIsProcessTrusted() is then true
/// even when Xcode is missing or set to "Ask First", where every read fails
enum XcodeAccess {
    case none
    /// 27.3+: something is allowed, but not Xcode at any time
    case incomplete
    case granted

    static var current: XcodeAccess {
        guard AXIsProcessTrusted() else { return .none }
        guard let targetOption else { return .granted }
        let options =
            [targetOption: XcodeObserver.xcodeBundleID, "AXTrustedCheckOptionPrompt": false] as CFDictionary
        return AXIsProcessTrustedWithOptions(options) ? .granted : .incomplete
    }

    /// 27.3+ replaced the toggle with a list the user fills in by hand
    static var needsManualGrant: Bool { targetOption != nil }

    /// shows the system prompt before 27.3. from 27.3 on it shows nothing and
    /// only lists us under "Recently Requested" behind the pane's + button
    static func request() {
        _ = AXIsProcessTrustedWithOptions(["AXTrustedCheckOptionPrompt": true] as CFDictionary)
    }

    /// kAXTrustedCheckOptionTargetBundleIdentifier, looked up at runtime so
    /// the binary builds with older SDKs and runs on older macOS
    private static let targetOption: String? = {
        guard let symbol = dlsym(dlopen(nil, RTLD_LAZY), "kAXTrustedCheckOptionTargetBundleIdentifier")
        else { return nil }
        return symbol.load(as: Unmanaged<CFString>.self).takeUnretainedValue() as String
    }()
}
