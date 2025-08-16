//
//  NavigationOptions.swift
//  WozaArt
//
//  Created by Cameron de Bruyn on 2025/07/23.
//

import SwiftUI

/// An enumeration of navigation options in the app.
enum NavigationOptions: Equatable, Hashable, Identifiable {
    /// A case that represents viewing the app's exhibitions, organized by continent.
    case exhibitions
    /// A case that represents viewing an artist's submissions.
    case submissions
    /// A case that represents viewing an artist's profile.
    case settings
    
    static let mainPages: [NavigationOptions] = [.exhibitions, .submissions, .settings]
    
    var id: String {
        switch self {
        case .exhibitions: return "Exhibitions"
        case .submissions: return "Submissions"
        case .settings: return "Settings"
        }
    }
    
    var name: LocalizedStringKey {
        switch self {
        case .exhibitions: LocalizedStringKey("Exhibitions")
        case .submissions: LocalizedStringKey("Submissions")
        case .settings: LocalizedStringKey("Settings")
        }
    }
    
    var symbolName: String {
        switch self {
        case .exhibitions: "building.columns"
        case .submissions: "map"
        case .settings: "book.closed"
        }
    }
    
    /// A view builder that the split view uses to show a view for the selected navigation option.
    @MainActor @ViewBuilder func viewForPage() -> some View {
        switch self {
        case .exhibitions: ExhibitionsView()
        case .submissions: SubmissionsView()
        case .settings: SettingsView()
        }
    }
}
