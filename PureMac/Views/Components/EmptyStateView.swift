import SwiftUI

struct EmptyStateView: View {
    let title: LocalizedStringKey
    let systemImage: String
    let description: LocalizedStringKey
    var action: (() -> Void)?
    var actionLabel: LocalizedStringKey?
    var tint: Color?

    init(_ title: LocalizedStringKey, systemImage: String, description: LocalizedStringKey,
         action: (() -> Void)? = nil, actionLabel: LocalizedStringKey? = nil, tint: Color? = nil) {
        self.title = title
        self.systemImage = systemImage
        self.description = description
        self.action = action
        self.actionLabel = actionLabel
        self.tint = tint
    }

    var body: some View {
        VStack(spacing: Metrics.m) {
            Spacer()
            ZStack {
                Circle()
                    .fill((tint ?? Brand.violet).opacity(0.14))
                    .frame(width: 84, height: 84)
                Image(systemName: systemImage)
                    .font(.system(size: 32, weight: .medium))
                    .foregroundStyle(tint ?? Brand.violet)
            }
            .accessibilityHidden(true)
            .padding(.bottom, Metrics.s)

            Text(title)
                .font(.title3.weight(.semibold))
                .multilineTextAlignment(.center)
            Text(description)
                .font(.callout)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .frame(maxWidth: 320)
            if let action, let label = actionLabel {
                Button(action: action) { Text(label) }
                    .buttonStyle(BrandProminentButtonStyle())
                    .padding(.top, Metrics.s)
            }
            Spacer()
        }
        .padding(Metrics.xl)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
