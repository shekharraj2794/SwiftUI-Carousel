//
//  ContentView.swift
//  CarouselPhoto
//
//  Created by Raj Shekhar on 01/11/25.
//
import SwiftUI


struct ContentView: View {
    var body: some View {
        ZStack {
            // Background Color
            Color(.systemBackground)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                VStack(spacing: 8) {
                    // Atlys Logo and Tagline
                    VStack(spacing: 4) {
                        HStack(spacing: 4) {
                            Text("atlys")
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.black)
                            
                            // Plane Icon
                            Image(systemName: "airplane")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(Color(red: 0.4, green: 0.3, blue: 0.8))
                                .rotationEffect(.degrees(-45))
                                .offset(x: -4, y: -4)
                        }
                        
                        Text("visas on time")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color(red: 0.4, green: 0.3, blue: 0.8))
                    }
                }
                .padding(.top, 60)
                .padding(.bottom, 30)
                
                Spacer()
                
                // MARK: - Carousel Section (Centered)
                CarouselView()
                    .padding(.horizontal, 0)
                
                Spacer()
                
                VStack(spacing: 4) {
                    Text("Get Visas")
                        .font(.system(size: 44, weight: .bold))
                        .foregroundColor(.black)
                    
                    Text("On Time")
                        .font(.system(size: 44, weight: .bold))
                        .foregroundColor(.black)
                }
                .padding(.bottom, 60)
            }
        }
    }
}
