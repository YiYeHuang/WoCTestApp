//
//  HomeView.swift
//  WoCTestApp
//
//  Created by YIYE HUANG on 2025-09-20.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        ZStack {
            // Background Image
            Image("background1")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .clipped()
                .ignoresSafeArea()
            
            // Content
            VStack(spacing: 30) {
                Image(systemName: "house.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.3), radius: 2, x: 1, y: 1)
                
                Text("Welcome Home!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.3), radius: 2, x: 1, y: 1)
                
                Text("This is your home dashboard. You can customize this view to show your most important information.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.3), radius: 1, x: 1, y: 1)
                    .padding(.horizontal, 40)
                
                HStack(spacing: 20) {
                    Button("Quick Action 1") {
                        // Add your action here
                        print("Quick Action 1 pressed")
                    }
                    .buttonStyle(.borderedProminent)
                    
                    Button("Quick Action 2") {
                        // Add your action here
                        print("Quick Action 2 pressed")
                    }
                    .buttonStyle(.bordered)
                }
            }
            .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .navigationTitle("Home")
    }
}

#Preview {
    HomeView()
}
