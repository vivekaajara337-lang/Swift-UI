//
//  JokeModelApp.swift
//  JokeModel
//
//  Created by Project on 03/08/26.
//

import SwiftUI
import CoreData

@main
struct JokeModelApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
