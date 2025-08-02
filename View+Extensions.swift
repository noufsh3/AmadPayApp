//
//  View+Extensions.swift
//  AmadPayApp
//
//  Created by Nouf AlShalhoub on 30/07/2025.
//

import SwiftUI

// Offset Key
struct OffsetKey: PreferenceKey{
    static var defaultValue: CGFloat = 0
    
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

extension View {
    @ViewBuilder
    func OffsetX(completion: @escaping (CGFloat) -> ()) -> some View {
        self
            .overlay{
                GeometryReader{
                    let minX = $0.frame(in: .scrollView(axis: .horizontal)).minX
                    
                    Color.clear
                        .preference(key: OffsetKey.self, value:minX)
                        .onPreferenceChange(OffsetKey.self, perform: completion)
                
                }
            }
    }
    
}
