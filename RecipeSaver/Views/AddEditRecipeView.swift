//
//  AddEditRecipeView.swift
//  RecipeSaver
//
//  Created by Purve Mahesh Patel on 10/14/25.
//

import SwiftUI
import CoreData

struct AddEditRecipeView: View {
    @Environment(\.managedObjectContext) private var context
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var vm: RecipesViewModel

    var recipe: Recipe?

    @State private var name = ""
    @State private var category = "Main"
    @State private var prepTime = 10
    @State private var ingredients = ""
    @State private var notes = ""
    @State private var alertMessage = ""
    @State private var showAlert = false

    let categories = ["Breakfast", "Lunch", "Dinner", "Dessert", "Snack", "Other"]

    init(recipe: Recipe?) {
        self.recipe = recipe
        _vm = ObservedObject(initialValue: RecipesViewModel(context: PersistenceController.shared.container.viewContext))
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Basic Info") {
                    TextField("Recipe Name", text: $name)
                    Picker("Category", selection: $category) {
                        ForEach(categories, id: \.self) { Text($0) }
                    }
                    Stepper("Prep Time: \(prepTime) min", value: $prepTime, in: 0...300)
                }

                Section("Ingredients") {
                    TextEditor(text: $ingredients)
                        .frame(minHeight: 100)
                }

                Section("Notes") {
                    TextEditor(text: $notes)
                        .frame(minHeight: 80)
                }
            }
            .navigationTitle(recipe == nil ? "Add Recipe" : "Edit Recipe")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") { save() }
                }
            }
            // ✅ Corrected alert syntax
            .alert("Validation Error", isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(alertMessage)
            }
            .onAppear { load() }
        }
    }

    func load() {
        guard let r = recipe else { return }
        name = r.safeName
        category = r.safeCategory
        prepTime = r.safePrepTime
        ingredients = r.safeIngredients
        notes = r.safeNotes
    }

    func save() {
        if let err = vm.validate(name: name) {
            alertMessage = err
            showAlert = true
            return
        }
        do {
            if let r = recipe {
                try vm.update(r, name: name, category: category, prepTime: prepTime, ingredients: ingredients, notes: notes)
            } else {
                try vm.add(name: name, category: category, prepTime: prepTime, ingredients: ingredients, notes: notes)
            }
            dismiss()
        } catch {
            alertMessage = "Save failed: \(error.localizedDescription)"
            showAlert = true
        }
    }
}
