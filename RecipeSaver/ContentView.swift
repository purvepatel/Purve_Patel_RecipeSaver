//
//  ContentView.swift
//  RecipeSaver
//
//  Created by Purve Mahesh Patel on 10/14/25.
//

import SwiftUI
import CoreData

struct ContentView: View {
    var body: some View {
        NavigationStack {
            RecipeListView()
        }
    }
}

#Preview {
    ContentView()
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}
