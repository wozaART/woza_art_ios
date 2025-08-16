//
//  ExhibitionListItemView.swift
//  WozaArt
//
//  Created by Cameron de Bruyn on 2025/07/24.
//

import SwiftUI

/// A view that shows a single exhibition in a list.
struct ExhibtionListItemView: View {
    let exhibition: Exhibition

    var body: some View {
        Image(exhibition.thumbnailImageName)
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
            .overlay {
                ReadabilityRoundedRectangle()
            }
            .clipped()
            .cornerRadius(16)
            .overlay(alignment: .bottom) {
                Text(exhibition.title)
                    .font(.title3).fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.white)
                    .padding(.bottom)
            }
    }
}

#Preview {
    ModelContainerPreview(ExhibitionSampleData.inMemoryContainer) {
        VStack {
            ExhibtionListItemView(exhibition: Exhibition.curiousCollective)
            ExhibtionListItemView(exhibition: Exhibition.curiousCollective)
            ExhibtionListItemView(exhibition: Exhibition.curiousCollective)
        }
        .padding()
        .frame(minWidth: 300, alignment: .leading)
    }
}
