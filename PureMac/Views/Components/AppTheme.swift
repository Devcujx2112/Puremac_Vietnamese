import AppKit
import SwiftUI

enum AppearanceMode: String, CaseIterable, Identifiable {
    case system, light, dark

    var id: String { rawValue }

    var label: String {
        switch self {
        case .system: return "System"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }

    var icon: String {
        switch self {
        case .system: return "circle.lefthalf.filled"
        case .light: return "sun.max.fill"
        case .dark: return "moon.fill"
        }
    }

    var nsAppearance: NSAppearance? {
        switch self {
        case .system: return nil
        case .light: return NSAppearance(named: .aqua)
        case .dark: return NSAppearance(named: .darkAqua)
        }
    }
}

@MainActor
final class ThemeManager: ObservableObject {
    static let shared = ThemeManager()

    @AppStorage("PureMac.Appearance") private var rawValue = AppearanceMode.system.rawValue

    private init() {
        applyToApp()
    }

    var appearance: AppearanceMode {
        get { AppearanceMode(rawValue: rawValue) ?? .system }
        set {
            rawValue = newValue.rawValue
            objectWillChange.send()
            applyToApp()
        }
    }

    func applyToApp() {
        NSApplication.shared.appearance = appearance.nsAppearance
    }
}

enum Tint {
    static let accent = Color(nsColor: .controlAccentColor)
    static let teal = Color(nsColor: .systemTeal)
    static let blue = Color(nsColor: .systemBlue)
    static let green = Color(nsColor: .systemGreen)
    static let orange = Color(nsColor: .systemOrange)
    static let purple = Color(nsColor: .systemPurple)
    static let pink = Color(nsColor: .systemPink)
    static let cyan = Color(nsColor: .systemCyan)
    static let red = Color(nsColor: .systemRed)
    static let yellow = Color(nsColor: .systemYellow)
}

enum MotionTokens {
    static let snappy = Animation.spring(response: 0.28, dampingFraction: 0.82)
    static let gentle = Animation.spring(response: 0.46, dampingFraction: 0.88)
    static let press = Animation.easeOut(duration: 0.1)
}

private struct InterfaceMotionKey: EnvironmentKey {
    static let defaultValue = false
}

extension EnvironmentValues {
    var interfaceMotionEnabled: Bool {
        get { self[InterfaceMotionKey.self] }
        set { self[InterfaceMotionKey.self] = newValue }
    }
}

struct InterfaceMotion: ViewModifier {
    @AppStorage("settings.general.animateInterface") private var animationsEnabled = true
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.controlActiveState) private var controlState

    static func isEnabled(animationsEnabled: Bool, reduceMotion: Bool, windowActive: Bool) -> Bool {
        animationsEnabled && !reduceMotion && windowActive
    }

    func body(content: Content) -> some View {
        let enabled = Self.isEnabled(animationsEnabled: animationsEnabled, reduceMotion: reduceMotion,
                                     windowActive: controlState != .inactive)
        content
            .environment(\.interfaceMotionEnabled, enabled)
            .transaction { transaction in
                if !enabled {
                    transaction.animation = nil
                    transaction.disablesAnimations = true
                }
            }
    }
}

struct ToolSymbol: View {
    let systemName: String
    var tint: Color = .secondary
    var size: CGFloat = 26

    var body: some View {
        Image(systemName: systemName)
            .font(.system(size: size * 0.56, weight: .regular))
            .foregroundStyle(tint)
            .frame(width: size, height: size)
    }
}

struct AmbientBackdrop: View {
    var body: some View {
        Color(nsColor: .windowBackgroundColor)
            .ignoresSafeArea()
    }
}

/// A content card: rounded surface with a hairline border. Stacked cards replace
/// the old divider bands so each feature page reads as a set of distinct panels.
struct ToolSection<Content: View>: View {
    var padding: CGFloat = 16
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(nsColor: .controlBackgroundColor).opacity(0.55),
                        in: RoundedRectangle(cornerRadius: Metrics.radiusL, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Metrics.radiusL, style: .continuous)
                    .strokeBorder(Color.primary.opacity(0.08))
            )
    }
}

/// Feature page header: large title, optional one-line subtitle, and trailing actions.
struct PageHeader<Trailing: View>: View {
    let title: LocalizedStringKey
    var subtitle: LocalizedStringKey?
    @ViewBuilder var trailing: Trailing

    init(_ title: LocalizedStringKey, subtitle: LocalizedStringKey? = nil,
         @ViewBuilder trailing: () -> Trailing = { EmptyView() }) {
        self.title = title
        self.subtitle = subtitle
        self.trailing = trailing()
    }

    var body: some View {
        HStack(alignment: .center, spacing: Metrics.xl) {
            VStack(alignment: .leading, spacing: Metrics.xs) {
                Text(title)
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .accessibilityAddTraits(.isHeader)
                if let subtitle {
                    Text(subtitle)
                        .font(.callout)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer(minLength: Metrics.l)
            trailing
        }
    }
}

extension Font {
    /// Title style shared by every feature page header.
    static let pageTitle = Font.system(size: 26, weight: .bold, design: .rounded)
}

/// Icon tile with the brand gradient, used for feature headers and hero rows.
struct GradientIconTile: View {
    let systemName: String
    var tint: LinearGradient = Brand.gradient
    var size: CGFloat = 44

    var body: some View {
        Image(systemName: systemName)
            .font(.system(size: size * 0.46, weight: .semibold))
            .foregroundStyle(.white)
            .frame(width: size, height: size)
            .background(tint, in: RoundedRectangle(cornerRadius: size * 0.28, style: .continuous))
            .shadow(color: Brand.violet.opacity(0.25), radius: 6, y: 3)
            .accessibilityHidden(true)
    }
}

struct StatusChip: View {
    let label: String
    var systemImage: String? = nil
    var tint: Color = Tint.accent

    var body: some View {
        HStack(spacing: 5) {
            if let systemImage {
                Image(systemName: systemImage)
                    .foregroundStyle(tint)
                    .accessibilityHidden(true)
            }
            Text(label)
                .foregroundStyle(.secondary)
        }
        .font(.caption)
        .monospacedDigit()
        .padding(.horizontal, 8)
        .padding(.vertical, 3)
        .background(tint.opacity(0.12), in: Capsule())
    }
}

struct SectionHeader: View {
    let title: LocalizedStringKey

    init(_ title: LocalizedStringKey) {
        self.title = title
    }

    var body: some View {
        Text(title)
            .font(.system(size: 15, weight: .semibold))
    }
}

struct PressableScale: ViewModifier {
    @State private var hovering = false
    @State private var pressing = false
    var hoverScale: CGFloat = 1.006
    var lift = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func body(content: Content) -> some View {
        content
            .scaleEffect(reduceMotion ? 1 : pressing ? 0.985 : hovering ? hoverScale : 1)
            .shadow(color: .black.opacity(lift && hovering ? 0.06 : 0), radius: 10, y: 4)
            .animation(reduceMotion ? nil : MotionTokens.snappy, value: hovering)
            .animation(reduceMotion ? nil : MotionTokens.press, value: pressing)
            .onHover { hovering = $0 }
            .simultaneousGesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { _ in pressing = true }
                    .onEnded { _ in pressing = false }
            )
    }
}

extension View {
    func pressable(hoverScale: CGFloat = 1.006, lift: Bool = false) -> some View {
        modifier(PressableScale(hoverScale: hoverScale, lift: lift))
    }
}

/// PureMac brand palette: violet to cyan, used for primary actions and hero surfaces.
enum Brand {
    static let violet = Color(red: 0.43, green: 0.27, blue: 0.96)
    static let cyan = Color(red: 0.13, green: 0.78, blue: 0.92)
    static let gradient = LinearGradient(colors: [violet, cyan], startPoint: .topLeading, endPoint: .bottomTrailing)
    static let heroGradient = LinearGradient(
        colors: [Color(red: 0.20, green: 0.11, blue: 0.48), Color(red: 0.04, green: 0.27, blue: 0.40)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
}

/// Filled gradient capsule for the single most important action on a screen.
struct BrandProminentButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.body.weight(.semibold))
            .foregroundStyle(.white)
            .padding(.horizontal, 20)
            .padding(.vertical, 9)
            .background(Brand.gradient, in: Capsule())
            .shadow(color: Brand.violet.opacity(0.35), radius: 10, y: 4)
            .opacity(isEnabled ? (configuration.isPressed ? 0.85 : 1) : 0.45)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
    }
}

/// Dark gradient surface. Forces dark appearance so labels inside stay legible.
struct HeroCard<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Brand.heroGradient, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .strokeBorder(.white.opacity(0.08))
            )
            .shadow(color: .black.opacity(0.18), radius: 16, y: 8)
            .environment(\.colorScheme, .dark)
    }
}

/// Shared spacing and corner-radius scale. Use these instead of ad-hoc numbers in new code.
enum Metrics {
    static let xs: CGFloat = 4
    static let s: CGFloat = 8
    static let m: CGFloat = 12
    static let l: CGFloat = 16
    static let xl: CGFloat = 24
    static let radiusS: CGFloat = 8
    static let radiusM: CGFloat = 12
    static let radiusL: CGFloat = 18
}
