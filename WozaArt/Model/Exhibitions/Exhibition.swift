//
//  Exhibition.swift
//  WozaArt
//
//  Created by Cameron de Bruyn on 2025/07/23.
//

import SwiftUI
import SwiftData

/// A representation of an art exhibition.
@Model
nonisolated class Exhibition {
    /// A unique identifier associated with each exhibition.
    @Attribute(.unique) var code: String

    /// The title of the exhibition.
    var title: String
    
    /// The description of the exhibition.
    var subtitle: String
    
    /// The webURL of the exhibition.
    var webURL: URL
    
    /// The opening date of the exhibition
    var openingDate: Date
    
    /// The closing date of the exhibition
    var closingDate: Date
    
    /// The exhibtion status
    var exhibitionStatus: ExhibitionStatus
    
    /// This is a group exhibition
    var groupExhibition: Bool
    
    var backgroundImageName: String {
        return "\(code)"
    }
    
    var thumbnailImageName: String {
        return "\(code)-thumb"
    }

    /// Creates a new exhibition from the specified values.
    init(
        code: String,
        title: String,
        subtitle: String,
        webURL: URL,
        openingDate: Date,
        closingDate: Date,
        exhibitionStatus: ExhibitionStatus,
        submissionStatus: SubmissionStatus,
        groupExhibition: Bool
    ) {
        self.code = code
        self.title = title
        self.subtitle = subtitle
        self.webURL = webURL
        self.openingDate = openingDate
        self.closingDate = closingDate
        self.exhibitionStatus = exhibitionStatus
        self.groupExhibition = groupExhibition
    }
}

// A convenience for accessing an exhibition in an array by its identifier.
extension Array where Element: Exhibition {
    /// Gets the first quake in the array with the specified ID, if any.
    subscript(id: Exhibition.ID?) -> Exhibition? {
        first { $0.id == id }
    }
}

// A string represenation of the exhibition.
extension Exhibition: CustomStringConvertible {
    var description: String {
        "\(title) | \(subtitle)"
    }
}

extension Exhibition {
    enum ExhibitionSection: String, CaseIterable {
        case upcoming
        case completed
        
        var name: LocalizedStringResource {
            switch self {
            case .upcoming: LocalizedStringResource("Upcoming")
            case .completed: LocalizedStringResource("Completed")
            }
        }
    }
    
    static let exhibitionSections: [ExhibitionSection] = [.upcoming, .completed]
}
