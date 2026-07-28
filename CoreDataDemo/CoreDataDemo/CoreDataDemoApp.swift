//
//  CoreDataDemoApp.swift
//  CoreDataDemo
//
//  Created by Project on 20/07/26.
//

import SwiftUI
import CoreData

@main
struct CoreDataDemoApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
