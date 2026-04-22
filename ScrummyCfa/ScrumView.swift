//
//  ScrumView.swift
//  ScrummyCfa
//
//  Created by Stagiaire on 22/04/2026.
//

import SwiftUI

struct ScrumView: View {    
    @Binding var scrums: [DailyScrum]
    
    @State private var isPresentingNewScrumView = false
    @State private var newScrumData = DailyScrum.Data()
    
    let saveActions: () -> Void
    
    var body: some View {
        List {
            ForEach($scrums) { $scrum in
                NavigationLink(destination: DetailView(scrum: $scrum)){
                    CardView(scrum: scrum)
                }
                .listRowBackground(scrum.theme.mainColor)
            }
        }
        .navigationTitle("Scrum journalier")
        .toolbar {
            Button(action: {
                isPresentingNewScrumView = true
            }) {
                Image(systemName: "plus")
            }
        }
        .sheet(isPresented: $isPresentingNewScrumView) {
            NavigationView {
                DetailEditView(data: $newScrumData)
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Annuler") {
                                isPresentingNewScrumView = false
                                newScrumData = DailyScrum.Data()
                            }
                        }
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Création") {
                                let newScrum = DailyScrum(data: newScrumData)
                                scrums.append(newScrum)
                                isPresentingNewScrumView = false
                                newScrumData = DailyScrum.Data()
                                saveActions()
                            }
                        }
                    }
            }
        }
    }
}

//#Preview("Scrum View") {
//    @State var scrums: [DailyScrum] = DailyScrum.sampleData
//    return NavigationView {
//        ScrumView(scrums: $scrums)
//    }
//}
