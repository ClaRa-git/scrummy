//
//  CardView.swift
//  ScrummyCfa
//
//  Created by Stagiaire on 21/04/2026.
//

import SwiftUI

struct CardView: View {    
    let scrum: DailyScrum
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(scrum.title)
                .font(.headline)
            
            Spacer()
            HStack {
                Label("\(scrum.attendees.count)", systemImage: "person.3")
                Spacer()
                Label("\(scrum.lengthInMinutes)", systemImage: "clock")
            }
            .font(.caption)
        }
        .foregroundColor(scrum.theme.accentColor)
        .padding()
    }
}

#Preview("Card view", traits: .fixedLayout(width: 400, height: 60)) {
    let scrum = DailyScrum.sampleData[2]
    return CardView(scrum: scrum)
                .background(scrum.theme.mainColor)
}
