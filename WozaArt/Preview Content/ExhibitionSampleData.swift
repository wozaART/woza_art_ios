//
//  ExhibitionSampleData.swift
//  WozaArt
//
//  Created by Cameron de Bruyn on 2025/07/23.
//

import SwiftData
import SwiftUI

/// An actor that provides an in-memory model container for previews.
actor ExhibitionSampleData {
    @MainActor
    static var container: ModelContainer = {
        return try! inMemoryContainer()
    }()

    @MainActor
    static var inMemoryContainer: () throws -> ModelContainer = {
        let schema = Schema([Exhibition.self])
        let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(for: schema, configurations: [configuration])
        let sampleData: [any PersistentModel] = [
            Exhibition.curiousCollective
        ]
        Task { @MainActor in
            sampleData.forEach {
                container.mainContext.insert($0)
            }
        }
        return container
    }
}

// Default exhibitions for use in previews.
extension Exhibition {
    static var curiousCollective: Exhibition {
        .init(code: "curious_collective",
              title: "Curious Collective",
              subtitle: "",
              webURL: URL(string: "https://woza.art")!,
              openingDate: Date(),
              closingDate: Date(),
              exhibitionStatus: .upcoming,
              submissionStatus: .started,
              groupExhibition: true)
    }
}

extension Exhibition {
    static var sampleExhibitions: [Exhibition] {
        return [
            Exhibition.curiousCollective
        ]
    }
}
