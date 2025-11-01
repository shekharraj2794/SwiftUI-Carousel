//
//  CarouselCardView.swift
//  CarouselPhoto
//
//  Created by Raj Shekhar on 01/11/25.
//

import SwiftUI

struct CarouselCardView: View {
    let imageName: String
    let cityName: String
    let cardWidth: CGFloat
    let cardHeight: CGFloat
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Background Image
            Image(imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: cardWidth, height: cardHeight)
                .clipped()
            
            // Gradient overlay for better text visibility at bottom
            VStack {
                Spacer()
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.clear,
                        Color.black.opacity(0.4)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: cardHeight * 0.4)
            }
            
            // Text Labels at Bottom
            VStack(alignment: .leading, spacing: 12) {
                // City Name
                Text(cityName)
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)
                    .shadow(color: Color.black.opacity(0.5), radius: 2, x: 0, y: 1)
                    .padding(.leading, 20)
                
                // Visa Text with Blue Background - Rounded on trailing edge only
                Text("12K+ Visas on Atlys")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.leading, 20)
                    .padding(.trailing, 18)
                    .padding(.vertical, 9)
                    .background(
                        UnevenRoundedRectangle(
                            topLeadingRadius: 0,
                            bottomLeadingRadius: 0,
                            bottomTrailingRadius: 20,
                            topTrailingRadius: 20
                        )
                        .fill(Color.blue)
                    )
                    .shadow(color: Color.blue.opacity(0.4), radius: 4, x: 0, y: 2)
                    .fixedSize(horizontal: true, vertical: false)
            }
            .padding(.bottom, 24)
        }
        .frame(width: cardWidth, height: cardHeight)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: Color.black.opacity(0.25), radius: 20, x: 0, y: 10)
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(Color.white.opacity(0.2), lineWidth: 1)
        )
    }
}

// MARK: - Live Preview (Only Addition)
#Preview("Carousel Card", traits: .sizeThatFitsLayout) {
    CarouselCardView(
        imageName: "New_York_Empire_State_Building", // Replace with your actual image name
        cityName: "New York",
        cardWidth: 300,
        cardHeight: 300
    )
    .padding()
    .background(Color.gray.opacity(0.1))
}
