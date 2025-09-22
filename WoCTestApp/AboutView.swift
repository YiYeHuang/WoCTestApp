//
//  AboutView.swift
//  WoCTestApp
//
//  Created by YIYE HUANG on 2025-09-20.
//

import SwiftUI

struct AboutView: View {
    @State private var isAppeared = false
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 24) {
                // Hero Section with App Icon
                VStack(spacing: 20) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 22, style: .continuous)
                            .fill(.blue.gradient)
                            .frame(width: 100, height: 100)
                            .shadow(color: .blue.opacity(0.3), radius: 10, x: 0, y: 5)
                        
                        Image(systemName: "app.fill")
                            .font(.system(size: 50, weight: .medium))
                            .foregroundStyle(.white)
                    }
                    .scaleEffect(isAppeared ? 1.0 : 0.8)
                    .animation(.spring(response: 0.6, dampingFraction: 0.8), value: isAppeared)
                    
                    VStack(spacing: 8) {
                        Text("WoCTestApp")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .fontDesign(.rounded)
                        
                        Text("Version 1.0.0")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 6)
                            .background(.ultraThinMaterial, in: Capsule())
                    }
                }
                .padding(.top, 20)
                
                // Description Card
                VStack(alignment: .leading, spacing: 16) {
                    Label("About This App", systemImage: "info.circle.fill")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundStyle(.primary)
                    
                    Text("WoCTestApp is a sample macOS application built with SwiftUI. It demonstrates modern app architecture with a sidebar navigation, multiple views, and clean user interface design.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .lineSpacing(2)
                }
                .padding(20)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                .padding(.horizontal, 20)
                
                // Features Grid
                VStack(alignment: .leading, spacing: 16) {
                    Label("Features", systemImage: "star.fill")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundStyle(.primary)
                        .padding(.horizontal, 20)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 12) {
                        FeatureCard(icon: "sidebar.left", title: "Sidebar Navigation", color: .blue)
                        FeatureCard(icon: "chart.bar.fill", title: "Dashboard", color: .green)
                        FeatureCard(icon: "gear", title: "Settings", color: .orange)
                        FeatureCard(icon: "paintbrush.fill", title: "Modern UI", color: .purple)
                    }
                    .padding(.horizontal, 20)
                }
                
                // Stats Section
                HStack(spacing: 24) {
                    StatItem(title: "Built with", value: "SwiftUI", icon: "swift")
                    
                    Divider()
                        .frame(height: 40)
                    
                    StatItem(title: "Platform", value: "macOS", icon: "laptopcomputer")
                    
                    Divider()
                        .frame(height: 40)
                    
                    StatItem(title: "Year", value: "2025", icon: "calendar")
                }
                .padding(20)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                .padding(.horizontal, 20)
                
                // Footer
                VStack(spacing: 12) {
                    HStack(spacing: 8) {
                        Image(systemName: "person.circle.fill")
                            .foregroundStyle(.blue)
                        Text("Created by YIYE HUANG")
                            .font(.subheadline)
                            .fontWeight(.medium)
                    }
                    
                    Text("© 2025 All rights reserved")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }
                .padding(.bottom, 20)
            }
        }
        .navigationTitle("About")
        .background(.ultraThinMaterial)
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                isAppeared = true
            }
        }
    }
}

struct FeatureCard: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(color.gradient)
                    .frame(width: 44, height: 44)
                
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundStyle(.white)
            }
            
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

struct StatItem: View {
    let title: String
    let value: String
    let icon: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(.blue)
            
            Text(value)
                .font(.headline)
                .fontWeight(.semibold)
            
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    AboutView()
}