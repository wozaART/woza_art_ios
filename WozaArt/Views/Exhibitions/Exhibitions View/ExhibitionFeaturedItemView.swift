//
//  ExhibitionFeaturedItemView.swift
//  WozaArt
//
//  Created by Cameron de Bruyn on 2025/08/16.
//
//  Abstract:
//  A view that shows the featured exhibtion with a large image.

import SwiftUI

/// A view that shows the featured exhibition with a large image.
struct ExhibitionFeaturedItemView: View {
    @Environment(ModelData.self) var modelData
    let exhibition: Exhibition

    var body: some View {
        NavigationLink(value: exhibition) {
            Image(decorative: exhibition.backgroundImageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
                .clipped()
                .overlay(alignment: .bottom) {
                    VStack {
                        Text("Featured Exhibition", comment: "Big headline in the main image of featured exhibitions.")
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .opacity(0.8)
                        Text(exhibition.title)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Button("Learn More") {
                            modelData.path.append(exhibition)
                        }
                        .buttonStyle(.borderedProminent)
                        .padding(.bottom, 6)
                    }
                    .padding([.bottom], 40)
                }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    @Previewable @State var modelData = ModelData()
    
    ModelContainerPreview(ExhibitionSampleData.inMemoryContainer) {
        VStack {
            ExhibitionFeaturedItemView(exhibition: Exhibition.curiousCollective)
                .environment(modelData)
        }
        .padding()
        .frame(minWidth: 300, alignment: .leading)
    }
}
