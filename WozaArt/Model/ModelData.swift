//
//  AppModelData.swift
//  WozaArt
//
//  Created by Cameron de Bruyn on 2025/07/23.
//

import Foundation
import SwiftUI
import MapKit
import CoreLocation

/// A class the app uses to store and manage model data.
@Observable @MainActor
class ModelData {
    var exhibitions: [Exhibition] = []
    var featuredExhibition: Exhibition?
    var selectedExhibition: Exhibition? = nil
    
    var exhibitionsByCode: [String: Exhibition] = [:]
    
    var searchString: String = ""
    var path: NavigationPath = NavigationPath()
    
    var windowSize: CGSize = .zero

    init() {
        loadExhibitions()
    }
    
    func loadExhibitions() {
        exhibitions = Exhibition.sampleExhibitions
        
        for exhibition in exhibitions {
            exhibitionsByCode[exhibition.code] = exhibition
        }

        if let curiousCollectiveExhibition = exhibitionsByCode["curious_collective"] {
            featuredExhibition = curiousCollectiveExhibition
        }
    }
}
