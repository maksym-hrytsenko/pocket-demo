import SwiftUI
import PocketKit

/// Entry point the Pocket hub uses (see `entry` in pocket-module.json).
/// The demo shows every part of the contract: settings, storage, notifications, navigation.
public enum DemoAppModule: HubModule {
    enum SettingKey {
        static let step = "step"
        static let haptics = "haptics"
    }

    public static var manifest: ModuleManifest {
        ModuleManifest(
            name: String(localized: "demo.name", bundle: .module),
            summary: String(localized: "demo.summary", bundle: .module),
            icon: ModuleIcon(symbol: "plus.forwardslash.minus", tint: .teal),
            settings: [
                .stepper(
                    SettingKey.step,
                    title: String(localized: "demo.settings.step", bundle: .module),
                    footer: String(localized: "demo.settings.step.footer", bundle: .module),
                    range: 1...10,
                    default: 1
                ),
                .toggle(
                    SettingKey.haptics,
                    title: String(localized: "demo.settings.haptics", bundle: .module),
                    default: true
                ),
            ]
        )
    }

    public static func makeRootView(context: ModuleContext) -> some View {
        DemoAppRootView(context: context)
    }
}
