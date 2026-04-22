//
//  ThemeView.swift
//  ScrummyCfa
//
//  Created by Stagiaire on 22/04/2026.
//

import SwiftUI

struct ThemeView: View {
    let theme: Theme
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 4)
                .fill(theme.mainColor)
            Label(theme.name, systemImage: "paintpalette")
                .padding(4)
        }
        .foregroundColor(theme.accentColor)
        .fixedSize(horizontal: false, vertical: true)
    }
}

#Preview("Theme view", traits: .sizeThatFitsLayout) {
    ThemeView(theme: .buttercup)
}
