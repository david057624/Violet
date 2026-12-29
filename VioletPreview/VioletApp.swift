import SwiftUI
import UIKit

@main
struct VioletApp: App {
    var body: some Scene {
        WindowGroup { VioletHome().preferredColorScheme(.dark) }
    }
}

struct VioletHome: View {
    @State private var settings = false
    @State private var demo = false
    private let violet = Color(red: 0.65, green: 0.36, blue: 0.98)
    var body: some View {
        VStack(spacing: 22) {
            HStack {
                Text("Violet").font(.largeTitle.bold())
                Spacer()
                Button { settings = true } label: {
                    Image(systemName: "gearshape.fill").font(.title2)
                }
            }
            Spacer()
            ZStack {
                Circle().fill(violet.opacity(0.15)).frame(width: 156, height: 156)
                Image(systemName: "sparkle").font(.system(size: 86, weight: .medium))
                    .foregroundStyle(LinearGradient(colors: [.white, violet], startPoint: .top, endPoint: .bottom))
            }
            Text("Violet").font(.system(size: 42, weight: .bold))
            Text("Interface preview").foregroundStyle(.secondary)
            Spacer()
            VStack(spacing: 12) {
                HStack { Text("Device"); Spacer(); Text(UIDevice.current.model).foregroundStyle(.secondary) }
                Divider()
                HStack { Text("iOS"); Spacer(); Text(UIDevice.current.systemVersion).foregroundStyle(.secondary) }
            }.padding(18).background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 20))
            Button { demo = true } label: {
                Text("Jailbreak").font(.title3.bold()).frame(maxWidth: .infinity).padding(19)
                    .foregroundStyle(.white)
                    .background(LinearGradient(colors: [violet, .purple], startPoint: .leading, endPoint: .trailing), in: RoundedRectangle(cornerRadius: 18))
            }
            Text("UI demonstration only").font(.footnote).foregroundStyle(.secondary)
        }
        .padding(24)
        .background(LinearGradient(colors: [Color(red: 0.12, green: 0.07, blue: 0.19), .black], startPoint: .top, endPoint: .bottom).ignoresSafeArea())
        .tint(violet)
        .alert("Preview only", isPresented: $demo) {
            Button("OK", role: .cancel) {}
        } message: { Text("No device changes are performed.") }
        .sheet(isPresented: $settings) {
            NavigationView {
                Form {
                    Section("About") {
                        Text("Violet")
                        Text("Independent interface demonstration")
                    }
                    Section("Appearance") {
                        Label("Purple", systemImage: "paintpalette").foregroundStyle(violet)
                    }
                }
                .navigationTitle("Settings")
                .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Done") { settings = false } } }
            }.tint(violet)
        }
    }
}
