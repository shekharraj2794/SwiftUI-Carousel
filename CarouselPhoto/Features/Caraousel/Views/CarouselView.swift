//
//  CarouselView.swift
//  CarouselPhoto
//
//  Created by Raj Shekhar on 01/11/25.
//
import SwiftUI

struct CarouselView: View {
    @StateObject private var viewModel = CarouselViewModel()
    @State private var dragOffset: CGFloat = 0

    // Layout
    private let cardAspectRatio: CGFloat = 1.0
    private let visibleCardWidthRatio: CGFloat = 0.75
    private let sideCardOffset: CGFloat = 40

    // Visuals
    private let centerRestScale: CGFloat = 1.06
    private let sideRestScale: CGFloat = 0.72
    private let farRestScale: CGFloat = 0.58

    var body: some View {
        GeometryReader { proxy in
            let totalWidth = proxy.size.width
            let cardWidth = totalWidth * visibleCardWidthRatio
            let cardHeight = cardWidth / cardAspectRatio

            VStack(spacing: 30) {
                // MARK: - Carousel
                ZStack {
                    ForEach(viewModel.items.indices, id: \.self) { index in
                        let item = viewModel.items[index]
                        let position = index - viewModel.currentIndex

                        CarouselCardView(
                            imageName: item.imageName,
                            cityName: item.cityName,
                            cardWidth: cardWidth,
                            cardHeight: cardHeight
                        )
                        .scaleEffect(scale(for: position, cardWidth: cardWidth))
                        .offset(x: xOffset(for: position, cardWidth: cardWidth, proxy: proxy))
                        .offset(y: yOffset(for: position))
                        .zIndex(zIndex(for: position))
                        .opacity(opacity(for: position))
                    }
                }
                .frame(height: cardHeight * 1.1)
                .contentShape(Rectangle())
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            dragOffset = value.translation.width
                        }
                        .onEnded { value in
                            let threshold = cardWidth * 0.25
                            var newIndex = viewModel.currentIndex

                            if value.predictedEndTranslation.width < -threshold {
                                newIndex = min(viewModel.items.count - 1, viewModel.currentIndex + 1)
                            } else if value.predictedEndTranslation.width > threshold {
                                newIndex = max(0, viewModel.currentIndex - 1)
                            }

                            withAnimation(.interpolatingSpring(stiffness: 300, damping: 30)) {
                                viewModel.currentIndex = newIndex
                                dragOffset = 0
                            }
                        }
                )

                // MARK: - Page Control
                HStack(spacing: 8) {
                    ForEach(0..<viewModel.items.count, id: \.self) { index in
                        Capsule()
                            .fill(index == viewModel.currentIndex ? Color.blue : Color.gray.opacity(0.3))
                            .frame(width: index == viewModel.currentIndex ? 28 : 8, height: 8)
                    }
                }
                .padding(.leading, 80)
                .animation(.easeInOut(duration: 0.3), value: viewModel.currentIndex)
            }
            .onAppear {
                let middle = viewModel.items.count / 2
                if viewModel.currentIndex != middle {
                    viewModel.currentIndex = middle
                }
            }
        }
        .frame(maxHeight: .infinity)
    }

    // MARK: - Helper Functions

    private func xOffset(for position: Int, cardWidth: CGFloat, proxy: GeometryProxy) -> CGFloat {
        let centerX = proxy.size.width / 2
        let cardCenter = cardWidth / 2

        switch position {
        case 0:
            return centerX - cardCenter + dragOffset
        case -1:
            let baseOffset = centerX - cardCenter - (cardWidth - sideCardOffset)
            return baseOffset + dragOffset
        case 1:
            let baseOffset = centerX - cardCenter + (cardWidth - sideCardOffset)
            return baseOffset + dragOffset
        case let pos where pos < -1:
            let baseOffset = centerX - cardCenter - (cardWidth - sideCardOffset) - (CGFloat(abs(pos) - 1) * 100)
            return baseOffset + dragOffset
        case let pos where pos > 1:
            let baseOffset = centerX - cardCenter + (cardWidth - sideCardOffset) + (CGFloat(pos - 1) * 100)
            return baseOffset + dragOffset
        default:
            return centerX - cardCenter + dragOffset
        }
    }

    private func yOffset(for position: Int) -> CGFloat {
          return position == 0 ? 0 : 10
      }
    
    // Smoothly interpolate scale as a function of drag progress toward center.
    private func scale(for position: Int, cardWidth: CGFloat) -> CGFloat {
        let t = min(1, abs(dragOffset) / max(1, cardWidth))

        switch position {
        case 0:
            // Center slightly zoomed; ease down as user drags.
            return centerRestScale - 0.08 * t
        case -1, 1:
            // Side card grows toward center as you drag it in.
            return sideRestScale + (centerRestScale - sideRestScale) * t
        default:
            // Deep background cards stay small.
            return farRestScale
        }
    }

    private func zIndex(for position: Int) -> Double {
        switch position {
        case 0: return 3
        case -1, 1: return 2
        default: return 1
        }
    }

    private func opacity(for position: Int) -> Double {
        switch abs(position) {
        case 0: return 1.0
        case 1: return 0.95
        default: return 0.4
        }
    }
}
