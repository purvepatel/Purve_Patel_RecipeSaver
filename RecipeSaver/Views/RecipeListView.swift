//
//  RecipeListView.swift
//  RecipeSaver
//
//  Created by Purve Mahesh Patel on 10/14/25.
//

import SwiftUI
import CoreData

struct RecipeListView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        entity: Recipe.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \Recipe.createdAt, ascending: false)]
    ) var recipes: FetchedResults<Recipe>

    @State private var showAdd = false

    var body: some View {
        List {
            ForEach(recipes) { recipe in
                NavigationLink(destination: RecipeDetailView(recipe: recipe)) {
                    VStack(alignment: .leading) {
                        Text(recipe.safeName)
                            .font(.headline)
                        Text("\(recipe.safeCategory) • \(recipe.safePrepTime) min")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .swipeActions {
                    Button(role: .destructive) {
                        viewContext.delete(recipe)
                        try? viewContext.save()
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                }
            }
        }
        .navigationTitle("Recipes")
        .toolbar {
            Button {
                showAdd = true
            } label: {
                Image(systemName: "plus")
            }
        }
        .sheet(isPresented: $showAdd) {
            AddEditRecipeView(recipe: nil)
                .environment(\.managedObjectContext, viewContext)
        }
    }
}
