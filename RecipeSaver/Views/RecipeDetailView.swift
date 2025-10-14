//
//  RecipeDetailView.swift
//  RecipeSaver
//
//  Created by Purve Mahesh Patel on 10/14/25.
//

import SwiftUI
import CoreData

struct RecipeDetailView: View {
    @ObservedObject var recipe: Recipe
    @Environment(\.managedObjectContext) private var context
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm = RecipesViewModel(context: PersistenceController.shared.container.viewContext)

    @State private var showAlert = false
    @State private var alertMessage = ""

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(recipe.safeName)
                    .font(.largeTitle.bold())
                Text("\(recipe.safeCategory) • \(recipe.safePrepTime) min")
                    .foregroundColor(.secondary)

                Divider()
                Text("Ingredients").font(.headline)
                Text(recipe.safeIngredients.isEmpty ? "No ingredients listed." : recipe.safeIngredients)

                Divider()
                Text("Notes").font(.headline)
                Text(recipe.safeNotes.isEmpty ? "No notes." : recipe.safeNotes)

                Button(role: .destructive) {
                    try? vm.delete(recipe)
                    dismiss()
                } label: {
                    Label("Delete Recipe", systemImage: "trash")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)

                Button {
                    do {
                        let url = try vm.export(recipe)
                        alertMessage = "Exported to: \(url.lastPathComponent)"
                    } catch {
                        alertMessage = "Export failed."
                    }
                    showAlert = true
                } label: {
                    Label("Export to .txt", systemImage: "square.and.arrow.up")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }
            .padding()
        }
        .alert("Export Result", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
        .navigationTitle("Recipe Details")
    }
}

