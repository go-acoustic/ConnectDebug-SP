//
// Copyright (C) 2026 Acoustic, L.P. All rights reserved.
//
// NOTICE: This file contains material that is confidential and proprietary to
// Acoustic, L.P. and/or other developers. No license is granted under any
// intellectual or industrial property rights of Acoustic, L.P. except as may
// be provided in an agreement with Acoustic, L.P. Any unauthorized copying or
// distribution of content from this file is prohibited.
//

// The source of the ConnectWrapper target of the Connect-SP and ConnectDebug-SP packages.

@_exported import ConnectCore
import Foundation
import UserNotifications
#if Push
import ConnectPush
#endif

/// Push calls for plugins that link the `ConnectWrapper` product of the Connect package.
///
/// The `ConnectWrapper` product always links ConnectCore. It links ConnectPush only when the app
/// enables the `Push` trait of the Connect package: in the package dependency's settings of an app
/// project, or with `traits: ["Push"]` on the dependency in a `Package.swift`.
/// Plugin code that cannot know whether the app enabled the trait calls push through
/// this type, which compiles the same way in both cases. Without the trait ``isLinked`` is `false`
/// and every call does nothing.
///
/// Every member runs on the main actor, like `ConnectPush`: call it from the main thread, or
/// with `await MainActor.run { ... }` from elsewhere.
///
/// ## Example
/// ```swift
/// func application(_ application: UIApplication,
///                  didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
///     ConnectWrapperPush.didRegisterWithToken(deviceToken)
/// }
/// ```
@MainActor
public enum ConnectWrapperPush {

    /// Whether ConnectPush is linked, which is when the app enabled the `Push` trait.
    ///
    /// Use it to warn when the app's configuration asks for push but the trait is off.
    ///
    /// ## Example
    /// ```swift
    /// if pushEnabledInConfig && !ConnectWrapperPush.isLinked {
    ///     print("Push is configured but the Connect package trait Push is off")
    /// }
    /// ```
    public static var isLinked: Bool {
        #if Push
        return true
        #else
        return false
        #endif
    }

    /// Forwards the APNs device token to `ConnectSDK.shared.push`.
    ///
    /// Does nothing when push is not linked or not enabled.
    ///
    /// - Parameter token: The device token provided by APNs.
    ///
    /// ## Example
    /// ```swift
    /// ConnectWrapperPush.didRegisterWithToken(deviceToken)
    /// ```
    public static func didRegisterWithToken(_ token: Data) {
        #if Push
        (try? ConnectSDK.shared.push)?.didRegisterWithToken(token)
        #endif
    }

    /// Forwards an APNs registration failure to `ConnectSDK.shared.push`.
    ///
    /// Does nothing when push is not linked or not enabled.
    ///
    /// - Parameter error: The error APNs reported.
    ///
    /// ## Example
    /// ```swift
    /// ConnectWrapperPush.didFailToRegisterWithError(error)
    /// ```
    public static func didFailToRegisterWithError(_ error: Error) {
        #if Push
        (try? ConnectSDK.shared.push)?.didFailToRegisterWithError(error)
        #endif
    }

    /// Reports the outcome of the app's push permission request to `ConnectSDK.shared.push`.
    ///
    /// Does nothing when push is not linked or not enabled.
    ///
    /// - Parameter granted: Whether the user granted the permission.
    /// - Parameter error: The error of the request, if any.
    ///
    /// ## Example
    /// ```swift
    /// UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { granted, error in
    ///     Task { @MainActor in
    ///         ConnectWrapperPush.didReceiveAuthorization(granted: granted, error: error)
    ///     }
    /// }
    /// ```
    public static func didReceiveAuthorization(granted: Bool, error: Error?) {
        #if Push
        (try? ConnectSDK.shared.push)?.didReceiveAuthorization(granted: granted, error: error)
        #endif
    }

    /// Passes a notification response to `ConnectSDK.shared.push` in `.manual` push mode.
    ///
    /// - Parameter response: The response the app's `UNUserNotificationCenterDelegate` received.
    /// - Returns: `true` when the SDK handled a Connect push; `false` when the app should handle
    ///   the response, including whenever push is not linked or not enabled.
    ///
    /// ## Example
    /// ```swift
    /// if !ConnectWrapperPush.handle(response) {
    ///     // the app's own handling
    /// }
    /// ```
    @discardableResult
    public static func handle(_ response: UNNotificationResponse) -> Bool {
        #if Push
        return (try? ConnectSDK.shared.push)?.handle(response) ?? false
        #else
        return false
        #endif
    }

    /// Passes a notification shown in the foreground to `ConnectSDK.shared.push` in `.manual`
    /// push mode.
    ///
    /// - Parameter notification: The notification the app's `UNUserNotificationCenterDelegate`
    ///   is asked to present.
    /// - Returns: `true` when the SDK took a Connect push; `false` when the app should handle the
    ///   notification, including whenever push is not linked or not enabled.
    ///
    /// ## Example
    /// ```swift
    /// let options: UNNotificationPresentationOptions = ConnectWrapperPush.handleWillPresent(notification)
    ///     ? [.banner, .sound] : []
    /// ```
    @discardableResult
    public static func handleWillPresent(_ notification: UNNotification) -> Bool {
        #if Push
        return (try? ConnectSDK.shared.push)?.handleWillPresent(notification) ?? false
        #else
        return false
        #endif
    }
}
