import SwiftUI
import VulykKit

/// First screen of the module. The hub already provides the NavigationStack,
/// the title and the back/settings buttons.
struct DemoAppRootView: View {
    let context: ModuleContext

    var body: some View {
        ContentUnavailableView(
            String(localized: "demo.empty.title", bundle: .module),
            systemImage: "sparkles",
            description: Text("demo.empty.message", bundle: .module)
        )
    }
}

#Preview {
    NavigationStack {
        DemoAppRootView(context: .preview(moduleID: "demo"))
    }
}
