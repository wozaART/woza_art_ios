//
//  Item.swift
//  WozaArt
//
//  Created by Cameron de Bruyn on 2025/07/23.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
