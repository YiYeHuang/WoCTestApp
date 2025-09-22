//
//  SettingsView.swift
//  WoCTestApp
//
//  Created by YIYE HUANG on 2025-09-20.
//

import SwiftUI

struct SettingsView: View {
    @State private var enableNotifications = true
    @State private var darkMode = false
    @State private var autoSave = true
    @State private var refreshInterval = 30.0
    @State private var selectedLanguage = "English"
    
    let languages = ["English", "Spanish", "French", "German", "Japanese"]
    
    var body: some View {
        Form {
            Section("General") {
                HStack {
                    Image(systemName: "bell")
                        .foregroundColor(.blue)
                        .frame(width: 20)
                    Toggle("Enable Notifications", isOn: $enableNotifications)
                }
                
                HStack {
                    Image(systemName: "moon")
                        .foregroundColor(.purple)
                        .frame(width: 20)
                    Toggle("Dark Mode", isOn: $darkMode)
                }
                
                HStack {
                    Image(systemName: "square.and.arrow.down")
                        .foregroundColor(.green)
                        .frame(width: 20)
                    Toggle("Auto Save", isOn: $autoSave)
                }
            }
            
            Section("Preferences") {
                HStack {
                    Image(systemName: "globe")
                        .foregroundColor(.orange)
                        .frame(width: 20)
                    Picker("Language", selection: $selectedLanguage) {
                        ForEach(languages, id: \.self) { language in
                            Text(language).tag(language)
                        }
                    }
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "arrow.clockwise")
                            .foregroundColor(.blue)
                            .frame(width: 20)
                        Text("Refresh Interval")
                        Spacer()
                        Text("\(Int(refreshInterval)) seconds")
                            .foregroundColor(.secondary)
                    }
                    
                    Slider(value: $refreshInterval, in: 10...120, step: 10)
                }
            }
            
            Section("About") {
                HStack {
                    Image(systemName: "info.circle")
                        .foregroundColor(.blue)
                        .frame(width: 20)
                    VStack(alignment: .leading) {
                        Text("Version")
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                            .font(.caption)
                    }
                    Spacer()
                }
                
                HStack {
                    Image(systemName: "person.circle")
                        .foregroundColor(.green)
                        .frame(width: 20)
                    VStack(alignment: .leading) {
                        Text("Developer")
                        Text("YIYE HUANG")
                            .foregroundColor(.secondary)
                            .font(.caption)
                    }
                    Spacer()
                }
            }
            
            Section {
                Button("Reset to Defaults") {
                    resetToDefaults()
                }
                .foregroundColor(.red)
            }
        }
        .navigationTitle("Settings")
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    private func resetToDefaults() {
        enableNotifications = true
        darkMode = false
        autoSave = true
        refreshInterval = 30.0
        selectedLanguage = "English"
    }
}

#Preview {
    SettingsView()
}