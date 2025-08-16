//
//  SettingsView.swift
//  WozaArt
//
//  Created by Cameron de Bruyn on 2025/07/23.
//

import SwiftUI

/// A view that shows an artist's profile settings.
struct SettingsView: View {
    @Environment(ModelData.self) private var modelData
    
    var body: some View {
        @Bindable var modelData = modelData
        
        ScrollView(showsIndicators: false) {
            LazyVStack(alignment: .leading) {
                EmptyView()
            }
        }
        .ignoresSafeArea(.keyboard)
        .ignoresSafeArea(edges: .top)
        .toolbar(removing: .title)
    }
}
