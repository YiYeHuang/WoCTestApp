//
//  DashboardView.swift
//  WoCTestApp
//
//  Created by YIYE HUANG on 2025-09-20.
//

import SwiftUI

struct DashboardView: View {
    @State private var progress: Double = 0.7
    @State private var isAnimating = false
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 20) {
                // Statistics Cards
                StatCard(
                    title: "Total Users",
                    value: "1,234",
                    icon: "person.3.fill",
                    color: .blue
                )
                
                StatCard(
                    title: "Revenue",
                    value: "$45,678",
                    icon: "dollarsign.circle.fill",
                    color: .green
                )
                
                StatCard(
                    title: "Orders",
                    value: "567",
                    icon: "cart.fill",
                    color: .orange
                )
                
                StatCard(
                    title: "Growth",
                    value: "+12.5%",
                    icon: "chart.line.uptrend.xyaxis",
                    color: .purple
                )
            }
            .padding(.horizontal)
            
            // Progress Section
            VStack(alignment: .leading, spacing: 15) {
                Text("Monthly Progress")
                    .font(.headline)
                    .padding(.horizontal)
                
                VStack(spacing: 10) {
                    HStack {
                        Text("Goal Completion")
                        Spacer()
                        Text("\(Int(progress * 100))%")
                            .foregroundColor(.secondary)
                    }
                    
                    ProgressView(value: progress)
                        .progressViewStyle(LinearProgressViewStyle())
                        .scaleEffect(y: 2)
                }
                .padding()
                .background(Color(.controlBackgroundColor))
                .cornerRadius(10)
                .padding(.horizontal)
            }
            .padding(.top)
        }
        .navigationTitle("Dashboard")
        .onAppear {
            withAnimation(.easeInOut(duration: 1.0)) {
                isAnimating = true
            }
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(color)
                Spacer()
            }
            
            Text(value)
                .font(.title)
                .fontWeight(.bold)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.controlBackgroundColor))
        .cornerRadius(10)
    }
}

#Preview {
    DashboardView()
}