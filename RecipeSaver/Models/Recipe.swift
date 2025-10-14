//
//  Recipe.swift
//  RecipeSaver
//
//  Created by Purve Mahesh Patel on 10/14/25.
//

import Foundation
import CoreData

@objc(Recipe)
class Recipe: NSManagedObject {
    var safeName: String { name ?? "Untitled" }
    var safeCategory: String { category ?? "Other" }
    var safePrepTime: Int { Int(prepTime) }
    var safeIngredients: String { ingredients ?? "" }
    var safeNotes: String { notes ?? "" }
    var safeCreatedAt: Date { createdAt ?? Date() }
}

extension Recipe {
    @nonobjc class func fetchRequest() -> NSFetchRequest<Recipe> {
        NSFetchRequest<Recipe>(entityName: "Recipe")
    }

    @NSManaged var id: UUID?
    @NSManaged var name: String?
    @NSManaged var category: String?
    @NSManaged var prepTime: Int16
    @NSManaged var ingredients: String?
    @NSManaged var notes: String?
    @NSManaged var createdAt: Date?
}

extension Recipe: Identifiable {}
