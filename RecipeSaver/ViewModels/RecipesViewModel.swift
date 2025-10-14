//
//  RecipesViewModel.swift
//  RecipeSaver
//
//  Created by Purve Mahesh Patel on 10/14/25.
//

import Foundation
import CoreData
import Combine

final class RecipesViewModel: ObservableObject {
    private let context: NSManagedObjectContext
    private let persistence = PersistenceController.shared

    init(context: NSManagedObjectContext) {
        self.context = context
    }

    func add(name: String, category: String, prepTime: Int, ingredients: String, notes: String?) throws {
        let recipe = Recipe(context: context)
        recipe.id = UUID()
        recipe.name = name
        recipe.category = category
        recipe.prepTime = Int16(prepTime)
        recipe.ingredients = ingredients
        recipe.notes = notes
        recipe.createdAt = Date()
        try save()
    }

    func update(_ recipe: Recipe, name: String, category: String, prepTime: Int, ingredients: String, notes: String?) throws {
        recipe.name = name
        recipe.category = category
        recipe.prepTime = Int16(prepTime)
        recipe.ingredients = ingredients
        recipe.notes = notes
        try save()
    }

    func delete(_ recipe: Recipe) throws {
        context.delete(recipe)
        try save()
    }

    func export(_ recipe: Recipe) throws -> URL {
        try persistence.export(recipe: recipe)
    }

    func save() throws { try persistence.save(context: context) }

    func validate(name: String) -> String? {
        name.trimmingCharacters(in: .whitespaces).isEmpty ? "Recipe name is required." : nil
    }
}
