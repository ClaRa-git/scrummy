//
//  DetailEditView.swift
//  ScrummyCfa
//
//  Created by Stagiaire on 22/04/2026.
//

import SwiftUI
 
struct DetailEditView: View {
    
    @Binding var data: DailyScrum.Data
    @State private var newAttendeeName = ""
    
    var body: some View {
        Form {
            Section(header: Text("Info. Réunion")) {
                TextField("Titre", text: $data.title)
                
                HStack {
                    Slider(value: $data.lengthInMinutes, in: 5...30, step: 1)
                    Spacer()
                    Text("\(Int(data.lengthInMinutes)) minutes")
                }
                
                ThemePickerView(selection: $data.theme)
            }
            
            Section(header: Text("Participants")) {
                ForEach(data.attendees) { attendee in
                    Text(attendee.name)
                }
                .onDelete { indices in
                    data.attendees.remove(atOffsets: indices)
                }
                
                HStack {
                    TextField("Nouveau participant", text: $newAttendeeName)
                    
                    Button(action: {
                        withAnimation {
                            let attendee = DailyScrum.Attendee(name: newAttendeeName)
                            if attendee.name.count > 1 {
                                data.attendees.append(attendee)
                                newAttendeeName = ""
                            }
                        }
                    }) {
                        Image(systemName: "plus.circle.fill")
                    }
                }
            }
        }
    }
}
 
#Preview("Edit view", traits: .sizeThatFitsLayout) {
    DetailEditView(data: .constant(DailyScrum.sampleData[0].data))
}
