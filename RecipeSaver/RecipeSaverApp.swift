//
//  RecipeSaverApp.swift
//  RecipeSaver
//
//  Created by Purve Mahesh Patel on 10/14/25.
//

import SwiftUI
import CoreData 

@main
struct RecipeSaverApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
