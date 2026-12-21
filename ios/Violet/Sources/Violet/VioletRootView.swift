import SwiftUI

private enum Tab: String, CaseIterable { case home = "Home", terminal = "Terminal", device = "Device", settings = "Settings"
 var icon: String { switch self { case .home: "square.grid.2x2.fill"; case .terminal: "terminal.fill"; case .device: "iphone"; case .settings: "gearshape.fill" } }
}
private enum Mode: String, CaseIterable { case violet = "Violet", terminal = "Terminal", dopamine = "Dopamine" }

struct VioletRootView: View {
 @State private var tab: Tab = .home
 @State private var mode: Mode = .violet
 private let purple = Color(red: 0.62, green: 0.36, blue: 0.98)
 var body: some View {
  ZStack { Color(red: 0.055, green: 0.045, blue: 0.085).ignoresSafeArea()
   VStack(spacing: 0) { header
    ScrollView { VStack(alignment: .leading, spacing: 18) { modePicker
     switch tab { case .home: dashboard; case .terminal: terminal; case .device: device; case .settings: settings }
    }.padding(18) }
    HStack { ForEach(Tab.allCases, id: \.self) { item in Button { tab = item } label: {
     VStack(spacing: 5) { Image(systemName: item.icon); Text(item.rawValue).font(.system(size: 10, weight: .medium)) }
      .foregroundStyle(tab == item ? purple : .white.opacity(0.42)).frame(maxWidth: .infinity).padding(.vertical, 11)
    }.buttonStyle(.plain) } }.padding(.horizontal, 8).background(.ultraThinMaterial)
   }
  }.preferredColorScheme(.dark)
 }
 private var header: some View { HStack(spacing: 12) {
  Image(systemName: "bolt.fill").font(.title2.bold()).foregroundStyle(.white).frame(width: 42, height: 42).background(purple.gradient, in: RoundedRectangle(cornerRadius: 13))
  VStack(alignment: .leading, spacing: 2) { Text("Violet").font(.title2.bold()); Text("iOS environment").font(.caption).foregroundStyle(.white.opacity(0.48)) }
  Spacer(); Circle().fill(.orange).frame(width: 7, height: 7); Text("Development").font(.caption.weight(.semibold)).foregroundStyle(.orange)
 }.padding(.horizontal, 20).padding(.vertical, 14) }
 private var modePicker: some View { HStack { ForEach(Mode.allCases, id: \.self) { item in Button { mode = item } label: {
  Text(item.rawValue).font(.caption.weight(.semibold)).foregroundStyle(mode == item ? .white : .white.opacity(0.55)).frame(maxWidth: .infinity).padding(10).background(mode == item ? purple.opacity(0.32) : .clear, in: RoundedRectangle(cornerRadius: 10))
 }.buttonStyle(.plain) } }.padding(5).background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 14)) }
 private var dashboard: some View { VStack(alignment: .leading, spacing: 16) {
  VStack(alignment: .leading, spacing: 6) { Text("Good to see you").font(.title.bold()); Text("Your device at a glance.").foregroundStyle(.white.opacity(0.5)) }
  HStack { metric("Device", "iPhone", "iphone"); metric("iOS", "Detecting", "gear") }
  VStack(alignment: .leading, spacing: 14) { title("Environment", "3 components")
   row("Exploit", "Waiting for verified release", "Unavailable", .orange)
   row("Procursus", "Bootstrap not configured", "Not installed", .orange)
   row("Violet services", "Interface is ready", "Available", .green)
  }.card()
  VStack(alignment: .leading, spacing: 8) { title("Activity", "Latest")
   Text("Violet workspace initialized").font(.subheadline)
   Text("No exploit or bootstrap activity has been performed.").font(.caption).foregroundStyle(.white.opacity(0.48))
  }.card()
 } }
 private var terminal: some View { VStack(alignment: .leading, spacing: 14) { title("Terminal", "Read-only preview")
  VStack(alignment: .leading, spacing: 9) { Text("Violet shell interface").foregroundStyle(purple)
   Text(" $ violet status\n  device       pending detection\n  exploit      unavailable\n  procursus    not configured\n  services     interface ready")
   Text("Execution is disabled in this development build.").foregroundStyle(.orange)
  }.font(.system(.caption, design: .monospaced)).frame(maxWidth: .infinity, alignment: .leading).card()
 } }
 private var device: some View { VStack(alignment: .leading, spacing: 14) { title("Device information")
  row("Model", "Read from connected device", "Pending", .orange)
  row("Chip", "Automatic detection", "Pending", .orange)
  row("iOS build", "Exact build required", "Pending", .orange)
  row("Connection", "No device service connected", "Offline", .orange)
 }.card() }
 private var settings: some View { VStack(alignment: .leading, spacing: 14) { title("Settings")
  row("Appearance", "Violet purple theme", "Active", .green)
  row("Mode", "Switch without restarting", mode.rawValue, purple)
  row("Safety", "Unverified execution blocked", "Enabled", .green)
 }.card() }
 private func metric(_ title: String, _ value: String, _ icon: String) -> some View { VStack(alignment: .leading, spacing: 9) {
  Image(systemName: icon).foregroundStyle(purple); Text(value).font(.headline); Text(title).font(.caption).foregroundStyle(.white.opacity(0.45))
 }.frame(maxWidth: .infinity, alignment: .leading).card() }
 private func title(_ value: String, _ trailing: String? = nil) -> some View { HStack { Text(value).font(.headline); Spacer(); if let trailing { Text(trailing).font(.caption).foregroundStyle(.white.opacity(0.42)) } } }
 private func row(_ name: String, _ detail: String, _ state: String, _ color: Color) -> some View { HStack(spacing: 12) {
  Circle().fill(color).frame(width: 7, height: 7); VStack(alignment: .leading, spacing: 3) { Text(name).font(.subheadline.weight(.semibold)); Text(detail).font(.caption).foregroundStyle(.white.opacity(0.46)) }
  Spacer(); Text(state).font(.caption.weight(.medium)).foregroundStyle(color).multilineTextAlignment(.trailing)
 } }
}
private extension View { func card() -> some View { padding(16).background(Color.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 18)).overlay(RoundedRectangle(cornerRadius: 18).stroke(.white.opacity(0.06), lineWidth: 1)) } }