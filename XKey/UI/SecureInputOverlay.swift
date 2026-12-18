//
//  SecureInputOverlay.swift
//  XKey
//
//  Shared Secure Input warning presenter for XKey.app and standalone XKeyIM.
//

import Foundation
import SwiftUI

final class SecureInputOverlay: SecureInputPresenting {
    static let shared = SecureInputOverlay()

    /// Independent from translation and other overlays.
    private let overlay = FloatingOverlay()

    private init() {}

    func show(appName: String) {
        let isLoginWindow = Self.isLoginWindow(appName)
        overlay.show(
            content: AnyView(OverlayWarningView(
                title: String(localized: "Secure Input đang bật"),
                subtitle: Self.subtitle(for: appName)
            )),
            position: .bottomCenter,
            autoHideAfter: isLoginWindow ? 12 : 5  // the fix steps need longer to read
        )
    }

    /// macOS can leave the lock screen holding Secure Input after unlock. Locking again does not clear it.
    static func isLoginWindow(_ appName: String) -> Bool {
        appName == "loginwindow" || appName == "com.apple.loginwindow"
    }

    static func subtitle(for appName: String) -> String {
        if isLoginWindow(appName) {
            return String(localized: "Lỗi macOS: màn hình khóa vẫn giữ Secure Input sau khi mở khóa.\nĐăng xuất rồi đăng nhập lại để sửa.")
        }
        return String(localized: "\(appName) đang chặn XKey xử lý Tiếng Việt")
    }

    func hide() {
        overlay.hide()
    }
}
