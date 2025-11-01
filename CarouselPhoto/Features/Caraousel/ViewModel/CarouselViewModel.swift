import Foundation
import Combine

class CarouselViewModel: ObservableObject {
    @Published var items: [CarouselItem] = []
    @Published var currentIndex: Int = 0
    
    init() {
        setupDestinations()
    }
    
    private func setupDestinations() {
        let destinations = [
            ("Dubai_Burj_Khalifa", "Dubai"),
            ("Kuala_Lumpur_Petronas_Towers", "Malaysia"),
            ("Kuala_Lumpur_Skyline", "Kuala Lumpur"),
            ("London_Big_Ben_and_Thames", "London"),
            ("Malaysia", "Malaysia"),
            ("New_York_Empire_State_Building", "New York"),
            ("Paris_Eiffel_Tower_at_Sunset", "Paris"),
            ("Singapore_Marina_Bay_Sands_Night", "Singapore"),
            ("Sydney_Opera_House_and_Harbour_Bridge", "Sydney"),
            ("Tokyo_Tower", "Tokyo")
        ]
        
        items = destinations.map { CarouselItem(imageName: $0.0, cityName: $0.1) }
        currentIndex = items.count / 2
    }
}
