//
//  ExhibitionsView.swift
//  WozaArt
//
//  Created by Cameron de Bruyn on 2025/07/23.
//

import SwiftUI
import SwiftData

/// A view that shows a featured exhibition, and other exhibitions.
struct ExhibitionsView: View {
    @Environment(ModelData.self) private var modelData
    @Environment(\.isSearching) private var isSearching
    @Environment(\.modelContext) private var modelContext
    @Query private var exhibitions: [Exhibition]
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(alignment: .leading) {
                
                ExhibitionFeaturedItemView(exhibition: modelData.featuredExhibition!)
                    .flexibleHeaderContent()

                ForEach(Exhibition.exhibitionSections, id: \.self) { section in
                    ExhibitionSectionTitleView(title: section.name)
                }
            }
        }
        .flexibleHeaderScrollView()
        .ignoresSafeArea(.keyboard)
        .ignoresSafeArea(edges: .top)
        .toolbar(removing: .title)
    }
}

private struct ExhibitionSectionTitleView: View {
    var title: LocalizedStringResource
    
    var body: some View {
        Text(title)
            .font(.title2)
            .bold()
    }
}

#Preview {
    @Previewable @State var modelData = ModelData()
    
    ModelContainerPreview(ExhibitionSampleData.inMemoryContainer) {
        ExhibitionsView()
            .environment(modelData)
            .onGeometryChange(for: CGSize.self) { geometry in
                geometry.size
            } action: {
                modelData.windowSize = $0
            }
    }
}
