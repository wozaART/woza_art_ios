//
//  WozaArtApp.swift
//  WozaArt
//
//  Created by Cameron de Bruyn on 2025/07/23.
//

import SwiftUI
import SwiftData

@main
struct WozaArtApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Exhibition.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    /// An object that manages the app's data and state.
    @State private var modelData = ModelData()

    var body: some Scene {
        WindowGroup {
            WozaArtSplitView()
                .environment(modelData)
                .frame(minWidth: 375.0, minHeight: 375.0)
                // Keeps the current window's size for use in scrolling header calculations.
                .onGeometryChange(for: CGSize.self) { geometry in
                    geometry.size
                } action: {
                    modelData.windowSize = $0
                }
        }
        .modelContainer(sharedModelContainer)
    }
}
