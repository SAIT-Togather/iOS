//
//  PlaceStore.swift
//  SAIT
//
//  Created by 이머영 on 12/2/26.
//

import Foundation
import Combine

@MainActor
final class PlaceStore: ObservableObject {
    
    // MARK: - Properties
    
    @Published private(set) var places: [CouplePlace]
    
    // MARK: - Initializer
    
    init(places: [CouplePlace] = []) {
        self.places = places
    }
    
    // MARK: - Add Place
    
    func addPlace(_ place: CouplePlace) {
        places.append(place)
    }
    
    // MARK: - Delete Place
    
    func deletePlace(id: UUID) {
        places.removeAll { $0.id == id }
    }
    
    // MARK: - Toggle Like
    
    func toggleLike(id: UUID) {
        guard let index = places.firstIndex(
            where: { $0.id == id }
        ) else {
            return
        }
        
        places[index].isLiked.toggle()
    }
    
    // MARK: - Update Status
    
    func updateStatus(id: UUID, status: PlaceStatus) {
        guard let index = places.firstIndex(
            where: { $0.id == id }
        ) else {
            return
        }
        
        places[index].status = status
    }
    
    // MARK: - Update Place
    
    func updatePlace(_ place: CouplePlace) {
        guard let index = places.firstIndex(
            where: { $0.id == place.id }
        ) else {
            return
        }
        
        places[index] = place
    }
    
}
