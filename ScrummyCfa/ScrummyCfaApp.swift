//
//  ScrummyCfaApp.swift
//  ScrummyCfa
//
//  Created by Stagiaire on 21/04/2026.
//

import SwiftUI

@main
struct ScrummyCfaApp: App {

    @StateObject private var store = ScrumStore()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ScrumView(scrums: $store.scrums, saveActions: {})
                    .onChange(of: store.scrums) { newValue in
                        ScrumStore.save(scrums: newValue) { result in
                            if case .failure(let error) = result {
                                fatalError(error.localizedDescription)
                            }
                        }
                    }
            }
            .onAppear {
                ScrumStore.load { result in
                    switch result {
                    case .failure(let error):
                        fatalError(error.localizedDescription)

                    case .success(let scrums):
                        store.scrums = scrums
                        print("Success")
                    }
                }
            }
        }
    }
}
