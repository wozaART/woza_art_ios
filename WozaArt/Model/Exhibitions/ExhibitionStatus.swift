//
//  ExhibitionStatus.swift
//  WozaArt
//
//  Created by Cameron de Bruyn on 2025/07/23.
//

import Foundation

/// An enumeration of the states of the exhibition.
enum ExhibitionStatus: String, Codable, Identifiable, CaseIterable {
    case upcoming
    case open
    case closed
    
    var id: String {
        return self.rawValue
    }

    var description: LocalizedStringResource {
        switch self {
        case .upcoming:
            return LocalizedStringResource("Upcoming")
        case .open:
            return LocalizedStringResource("Open")
        case .closed:
            return LocalizedStringResource("Closed")
        }
    }
}
