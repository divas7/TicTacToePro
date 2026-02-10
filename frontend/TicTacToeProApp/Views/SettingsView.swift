import SwiftUI

struct SettingsView: View {
    @State private var soundEnabled: Bool = true
    @State private var difficulty: Double = 1.0 // Simple slider for now
    
    var body: some View {
        Form {
            Section(header: Text("Game Settings")) {
                Toggle("Sound Effects", isOn: $soundEnabled)
                
                VStack(alignment: .leading) {
                    Text("Difficulty")
                    Slider(value: $difficulty, in: 0...2, step: 1)
                }
            }
            
            Section(header: Text("About")) {
                Text("Version 1.0.0")
                Text("Created by AntiGravity")
            }
        }
        .navigationTitle("Settings")
    }
}
