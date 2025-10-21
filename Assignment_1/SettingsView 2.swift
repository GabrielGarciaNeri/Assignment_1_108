import SwiftUI

struct SettingsView: View {
    @AppStorage(SettingsKeys.theme) private var themeRaw: String = Theme.system.rawValue
    @AppStorage(SettingsKeys.fontSize) private var fontSize: Double = 14
    @AppStorage(SettingsKeys.accent) private var accentRaw: String = Accent.orange.rawValue

    var body: some View {
      
            Form {
                Section("Appearance") {
                    Picker("Theme", selection: Binding(
                        get: {Theme(rawValue: themeRaw) ?? .system},
                        set: {themeRaw = $0.rawValue}
                    ) ) {
                        ForEach(Theme.allCases) {t in
                            Text(t.title).tag(t)
                        }
                    }
                    .pickerStyle(.segmented)
                    
                    
                    HStack{
                        Text("Font Size: ")
                        Slider(value: $fontSize, in: 8...32, step: 1){
                            Text("Font Size")
                        }minimumValueLabel: {
                            Text("8")
                        }maximumValueLabel: {
                            Text("32")
                        }
                    }
                    .accessibilityLabel("Font Size")
                }
                
                Section("Accent Color") {
                    Picker("Accent", selection: Binding(
                        get: {Accent(rawValue: accentRaw) ?? .orange },
                        set: {accentRaw = $0.rawValue}
                    )) {
                        ForEach(Accent.allCases) {a in
                            HStack{
                                Circle()
                                    .fill(a.swiftUIColor)
                                    .frame(width: 20, height: 20)
                                Text(a.title)
                            }.tag(a)
                        }
                    }
                    
                }

                Section("Reset") {
                    Button( role: .destructive) {
                        themeRaw = Theme.system.rawValue
                        fontSize = 14
                        accentRaw = Accent.orange.rawValue
                    } label: {
                        Label("Reset Settings", systemImage: "arrow.2.circlepath.circle")
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }

#Preview {
    SettingsView()
}

