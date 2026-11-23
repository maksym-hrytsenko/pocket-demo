import SwiftUI
import PocketKit

/// First screen of the demo. The hub already provides the NavigationStack,
/// the title and the back/settings buttons.
struct DemoAppRootView: View {
    let context: ModuleContext

    @AppStorage private var count: Int
    @AppStorage private var step: Int
    @AppStorage private var haptics: Bool
    @State private var notificationState: NotificationState = .idle
    @State private var openedFromNotification = false
    @State private var isAboutShown = false

    /// Deep-link routes of the demo (`pockethub://demo/<route>`).
    enum Route {
        static let about = "about"
    }

    private enum NotificationState: Equatable {
        case idle, scheduled, denied
    }

    init(context: ModuleContext) {
        self.context = context
        // Values live in the module's own UserDefaults suite; defaults come from the manifest.
        _count = AppStorage(wrappedValue: 0, "count", store: context.defaults)
        _step = AppStorage(wrappedValue: 1, DemoAppModule.SettingKey.step, store: context.defaults)
        _haptics = AppStorage(wrappedValue: true, DemoAppModule.SettingKey.haptics, store: context.defaults)
    }

    var body: some View {
        List {
            if openedFromNotification {
                Section {
                    Label(String(localized: "demo.notification.opened", bundle: .module), systemImage: "bell.badge")
                        .foregroundStyle(.tint)
                }
            }

            Section {
                VStack(spacing: 16) {
                    Text(count, format: .number)
                        .font(.system(size: 72, weight: .bold, design: .rounded))
                        .monospacedDigit()
                        .contentTransition(.numericText(value: Double(count)))
                    HStack(spacing: 24) {
                        counterButton(systemImage: "minus") { $0.decrement(by: step) }
                        counterButton(systemImage: "plus") { $0.increment(by: step) }
                    }
                    Text(String(localized: "demo.counter.step \(step)", bundle: .module))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .sensoryFeedback(.increase, trigger: count) { _, _ in haptics }
            } footer: {
                Text("demo.counter.footer", bundle: .module)
            }

            Section {
                Button {
                    Task { await scheduleReminder() }
                } label: {
                    Label(String(localized: "demo.notification.button", bundle: .module), systemImage: "bell")
                }
                switch notificationState {
                case .idle: EmptyView()
                case .scheduled: Text("demo.notification.scheduled", bundle: .module).foregroundStyle(.secondary)
                case .denied: Text("demo.notification.denied", bundle: .module).foregroundStyle(.red)
                }
            } footer: {
                Text("demo.notification.footer", bundle: .module)
            }

            Section {
                NavigationLink {
                    DemoAboutView(context: context)
                } label: {
                    Label(String(localized: "demo.about.title", bundle: .module), systemImage: "info.circle")
                }
                Button {
                    context.showSettings()
                } label: {
                    Label(String(localized: "demo.openSettings", bundle: .module), systemImage: "slider.horizontal.3")
                }
            }
        }
        .navigationDestination(isPresented: $isAboutShown) {
            DemoAboutView(context: context)
        }
        .onAppear {
            context.onNotificationTap { _ in openedFromNotification = true }
            // The hub opens the module first, then hands over the notification's route.
            context.onOpenRoute { route in isAboutShown = route == Route.about }
        }
    }

    private func counterButton(systemImage: String, change: @escaping (inout DemoCounter) -> Void) -> some View {
        Button {
            var counter = DemoCounter(value: count)
            change(&counter)
            withAnimation { count = counter.value }
        } label: {
            Image(systemName: systemImage)
                .font(.title2.weight(.semibold))
                .frame(width: 64, height: 64)
        }
        .buttonStyle(.bordered)
        .buttonBorderShape(.circle)
    }

    private func scheduleReminder() async {
        guard await context.notifier.requestAuthorization() else {
            notificationState = .denied
            return
        }
        try? await context.notifier.schedule(
            id: "demo-reminder",
            title: String(localized: "demo.notification.title", bundle: .module),
            body: String(localized: "demo.notification.body \(count)", bundle: .module),
            trigger: .after(10),
            route: Route.about,
            userInfo: ["source": "demo-button"]
        )
        notificationState = .scheduled
    }
}

/// A pushed screen: shows that modules navigate inside the hub's stack.
private struct DemoAboutView: View {
    let context: ModuleContext

    var body: some View {
        List {
            Section {
                Text("demo.about.body", bundle: .module)
            }
            Section {
                LabeledContent(String(localized: "demo.about.id", bundle: .module), value: context.moduleID)
                LabeledContent(String(localized: "demo.about.defaults", bundle: .module),
                               value: ModuleContext.defaultsSuiteName(for: context.moduleID))
                VStack(alignment: .leading, spacing: 4) {
                    Text("demo.about.storage", bundle: .module)
                    Text(context.storageDirectory.path(percentEncoded: false))
                        .font(.caption.monospaced())
                        .foregroundStyle(.secondary)
                        .textSelection(.enabled)
                }
            }
        }
        .navigationTitle(String(localized: "demo.about.title", bundle: .module))
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        DemoAppRootView(context: .preview(moduleID: "demo"))
    }
}
