//
//  ContentView.swift
//  ScrummyCfa
//
//  Created by Stagiaire on 21/04/2026.
//

import SwiftUI

struct MeetingView: View {
    var body: some View {
        VStack {
            ProgressView(value: 5, total: 15)
            HStack {
                VStack(alignment: .leading) {
                    Text("Temps passé")
                        .font(.caption)
                    Label("300", systemImage: "hourglass.bottomhalf.fill")
                }
                Spacer()
                VStack(alignment: .trailing) {
                    Text("Temps restant")
                        .font(.caption)
                    Label("900", systemImage: "hourglass.tophalf.fill")
                }
            }
            Circle()
                .strokeBorder(style: .init(lineWidth: 24))
            HStack {
                Text("Participants 1 sur 3")
                Spacer()
                Button(action:{}) {
                    Image(systemName: "forward.fill")
                }
            }
        }
    }
}

#Preview {
    MeetingView()
}
