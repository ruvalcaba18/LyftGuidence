//
//  LyftGuidenceApp.swift
//  LyftGuidence
//
//  Created by jael ruvalcaba on 28/09/25.
//

import SwiftUI

@main
struct LyftGuidenceApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
