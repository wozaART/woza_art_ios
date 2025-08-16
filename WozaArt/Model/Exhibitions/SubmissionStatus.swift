//
//  SubmissionStatus.swift
//  WozaArt
//
//  Created by Cameron de Bruyn on 2025/07/23.
//

import Foundation

/// An enumeration of the states of the exhibition submission.
enum SubmissionStatus: String, Codable {
    case notStarted
    case started
    case ended
    
    var id: String {
        return self.rawValue
    }

    var description: LocalizedStringResource {
        switch self {
        case .notStarted:
            return LocalizedStringResource("Not Started")
        case .started:
            return LocalizedStringResource("Started")
        case .ended:
            return LocalizedStringResource("Ended")
        }
    }
}
