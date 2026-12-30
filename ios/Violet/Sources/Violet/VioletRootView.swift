// Violet's visual layout is adapted from Dopamine (MIT).
// Original UI: Lars Fröder (opa334), tomt000 and contributors.
// See LICENSE-Dopamine.md. This is a presentation-only application.

import SwiftUI
import UIKit

private let menuTint = Color(red: 21/255.0, green: 12/255.0, blue: 113/255.0)
private let accent = Color(red: 0.79, green: 0.64, blue: 1)

struct VioletRootView: View {
    @State private var showSettings = false
    @State private var showCredits = false
    @State private var showPreviewMessage = false

    var body: some View {
        GeometryReader { geometry in
            let compact = geometry.size.height < 620
            ScrollView {
                VStack(spacing: compact ? 24 : 30) {
                    header
                        .padding(.leading, 5)
                    Spacer(minLength: compact ? 5 : 16)
                    actionMenu(rowHeight: compact ? 52 : 73, inset: compact ? 10 : 20)
                    Spacer(minLength: compact ? 5 : 16)
                    jailbreakButton
                }
                .frame(maxWidth: 600)
                .frame(minHeight: max(0, geometry.size.height * 0.79))
                .padding(.horizontal, 30)
                .frame(maxWidth: .infinity)
                .padding(.top, max(14, geometry.size.height * 0.12))
                .padding(.bottom, 16)
            }
            .scrollIndicators(.hidden)
        }
        .background {
            GeometryReader { geometry in
                ZStack {
                    Color(red: 0.08, green: 0.035, blue: 0.18)
                    if let url = Bundle.main.url(forResource: "VioletBackground", withExtension: "jpg"),
                       let image = UIImage(contentsOfFile: url.path) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .frame(width: geometry.size.width, height: geometry.size.height)
                            .clipped()
                            .scaleEffect(1.13)
                            .blur(radius: 35)
                    }
                    Color(red: 0.06, green: 0.02, blue: 0.14).opacity(0.20)
                }
                .clipped()
            }
            .ignoresSafeArea()
        }
        .preferredColorScheme(.dark)
        .tint(accent)
        .sheet(isPresented: $showSettings) { VioletSettingsView() }
        .sheet(isPresented: $showCredits) { VioletCreditsView() }
        .alert("GUI preview only", isPresented: $showPreviewMessage) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Violet contains only the visual interface. No jailbreak or device changes are performed.")
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("Violet")
                .font(.system(size: 42, weight: .heavy, design: .rounded))
                .tracking(-1.8)
                .foregroundStyle(.white)
                .accessibilityAddTraits(.isHeader)
            Text("iOS \(UIDevice.current.systemVersion) · GUI preview")
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(.white)
            Text("Interface based on Dopamine")
                .font(.system(size: 14))
                .foregroundStyle(.white.opacity(0.60))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func actionMenu(rowHeight: CGFloat, inset: CGFloat) -> some View {
        VStack(spacing: 0) {
            menuRow("Settings", symbol: "gearshape", chevron: true, height: rowHeight) {
                showSettings = true
            }
            separator
            menuRow("Restart SpringBoard", symbol: "arrow.clockwise", enabled: false, height: rowHeight) {}
            separator
            menuRow("Reboot Userspace", symbol: "arrow.clockwise.circle", enabled: false, height: rowHeight) {}
            separator
            menuRow("Credits", symbol: "info.circle", chevron: true, height: rowHeight) {
                showCredits = true
            }
        }
        .padding(.horizontal, inset)
        .padding(.vertical, 5)
        .background(menuTint.opacity(0.47), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private var separator: some View {
        Rectangle()
            .fill(.white.opacity(0.18))
            .frame(height: 1)
            .padding(.horizontal, 10)
            .accessibilityHidden(true)
    }

    private func menuRow(_ label: String, symbol: String, chevron: Bool = false,
                         enabled: Bool = true, height: CGFloat,
                         action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: symbol)
                    .font(.system(size: 14, weight: .medium))
                    .frame(width: 22)
                Text(label)
                    .font(.system(size: 16, weight: .regular))
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
                Spacer(minLength: 6)
                if chevron {
                    Image(systemName: "chevron.forward")
                        .font(.system(size: 16))
                        .foregroundStyle(.white.opacity(0.6))
                }
            }
            .foregroundStyle(.white.opacity(enabled ? 1 : 0.36))
            .padding(.horizontal, 10)
            .frame(height: height)
            .contentShape(Rectangle())
        }
        .buttonStyle(VioletPressStyle())
        .disabled(!enabled)
    }

    private var jailbreakButton: some View {
        Button {
            showPreviewMessage = true
        } label: {
            HStack(spacing: 10) {
                Image(systemName: "lock.open").font(.system(size: 14, weight: .medium))
                Text("Jailbreak").font(.system(size: 18))
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 60)
            .background(menuTint.opacity(0.62), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            .contentShape(Rectangle())
        }
        .buttonStyle(VioletPressStyle())
        .accessibilityHint("Shows a message explaining this is a visual preview.")
    }
}

private struct VioletPressStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(configuration.isPressed ? 0.70 : 1)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

private struct VioletSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        NavigationStack {
            Form {
                Section("Appearance") {
                    HStack {
                        Label("Theme", systemImage: "paintpalette")
                        Spacer()
                        Circle().fill(accent).frame(width: 14, height: 14)
                        Text("Violet").foregroundStyle(.secondary)
                    }
                }
                Section("Device") {
                    LabeledContent("Model", value: UIDevice.current.model)
                    LabeledContent("iOS", value: UIDevice.current.systemVersion)
                }
                Section {
                    Text("This standalone interface does not modify iOS.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .preferredColorScheme(.dark)
        .tint(accent)
    }
}

private struct VioletCreditsView: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        NavigationStack {
            List {
                Section("Violet") {
                    Link(destination: URL(string: "https://github.com/david057624")!) {
                        HStack {
                            Text("david057624")
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.footnote.weight(.semibold))
                        }
                    }
                    .accessibilityLabel("david057624 on GitHub")
                    LabeledContent("Build", value: "GUI preview")
                }
                Section("Project credits") {
                    LabeledContent("Kernel R/W", value: "Terminus — Revealer Team")
                    LabeledContent("UI", value: "Dopamine — opa334")
                    Text("Terminus is credited as an external project; kernel R/W is not included in this GUI preview.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Section("Original interface") {
                    Text("Dopamine — Lars Fröder (opa334), tomt000 and contributors")
                    Text("Purple theme and visual layout adapted from the MIT-licensed project.")
                    if let url = URL(string: "https://github.com/opa334/Dopamine") {
                        Link("Source and credits", destination: url)
                    }
                }
            }
            .navigationTitle("Credits")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .preferredColorScheme(.dark)
        .tint(accent)
    }
}
