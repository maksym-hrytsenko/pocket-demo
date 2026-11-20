import SwiftUI
import VulykKit

/// Entry point the Vulyk hub uses (see `entry` in vulyk-module.json).
public enum DemoAppModule: HubModule {
    public static var manifest: ModuleManifest {
        ModuleManifest(
            name: String(localized: "demo.name", bundle: .module),
            summary: String(localized: "demo.summary", bundle: .module),
            icon: ModuleIcon(symbol: "sparkles", tint: .indigo)
        )
    }

    public static func makeRootView(context: ModuleContext) -> some View {
        DemoAppRootView(context: context)
    }
}
