//
//  PersistenceController.swift
//  RecipeSaver
//
//  Created by Purve Mahesh Patel on 10/14/25.
//

import CoreData
import Foundation

/// Handles Core Data setup (programmatic model so no .xcdatamodeld needed)
struct PersistenceController {
    static let shared = PersistenceController()
    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        let model = Self.makeModel()
        container = NSPersistentContainer(name: "RecipeSaverModel", managedObjectModel: model)

        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }

        container.loadPersistentStores { _, error in
            if let error = error as NSError? {
                fatalError("Unresolved error: \(error), \(error.userInfo)")
            }
        }
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
        container.viewContext.automaticallyMergesChangesFromParent = true
    }

    static func makeModel() -> NSManagedObjectModel {
        let model = NSManagedObjectModel()

        let entity = NSEntityDescription()
        entity.name = "Recipe"
        entity.managedObjectClassName = "Recipe"

        let id = NSAttributeDescription()
        id.name = "id"
        id.attributeType = .UUIDAttributeType

        let name = NSAttributeDescription()
        name.name = "name"
        name.attributeType = .stringAttributeType

        let category = NSAttributeDescription()
        category.name = "category"
        category.attributeType = .stringAttributeType

        let prepTime = NSAttributeDescription()
        prepTime.name = "prepTime"
        prepTime.attributeType = .integer16AttributeType
        prepTime.defaultValue = 0

        let ingredients = NSAttributeDescription()
        ingredients.name = "ingredients"
        ingredients.attributeType = .stringAttributeType
        ingredients.isOptional = true

        let notes = NSAttributeDescription()
        notes.name = "notes"
        notes.attributeType = .stringAttributeType
        notes.isOptional = true

        let createdAt = NSAttributeDescription()
        createdAt.name = "createdAt"
        createdAt.attributeType = .dateAttributeType
        createdAt.defaultValue = Date()

        entity.properties = [id, name, category, prepTime, ingredients, notes, createdAt]
        model.entities = [entity]
        return model
    }

    func save(context: NSManagedObjectContext) throws {
        if context.hasChanges {
            try context.save()
        }
    }

    func export(recipe: Recipe) throws -> URL {
        let safeName = recipe.safeName.replacingOccurrences(of: " ", with: "_")
        let filename = "\(safeName).txt"
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let url = docs.appendingPathComponent(filename)

        var text = "🍽️ Recipe: \(recipe.safeName)\n"
        text += "Category: \(recipe.safeCategory)\n"
        text += "Prep Time: \(recipe.safePrepTime) min\n\n"
        text += "Ingredients:\n\(recipe.safeIngredients)\n\n"
        text += "Notes:\n\(recipe.safeNotes)\n"
        text += "\nExported: \(Date())"

        try text.write(to: url, atomically: true, encoding: .utf8)
        return url
    }
}
