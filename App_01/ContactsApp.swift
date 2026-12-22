//
//  App_01App.swift
//  App_01
//
//  Created by Nethra Kalaimani on 23/10/26.
//

import SwiftUI
import SwiftData
@main
struct ContactsApp: App {

    private let container: ModelContainer

    @State private var viewModel: ContactViewModel

    init() {
        let container = try! ModelContainer(for: Contact.self, ContactTag.self)
        self.container = container
        
        container.mainContext.autosaveEnabled = false

        let dataActor = ContactDataActor(modelContainer: container)
        self.viewModel = ContactViewModel(dataActor: dataActor)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .environment(viewModel)
        .modelContainer(container)
        // retrival - @Environment(Type of the variable)
    }
}
