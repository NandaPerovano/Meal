//
//  Meal.swift
//  MealApp
//
//  Created by Fernanda Perovano on 29/07/25.
//

struct MealResponse: Codable {
    let meals: [Meal]?
}

struct Meal: Codable, Identifiable {
    let idMeal: String
    let strMeal: String
    let strMealThumb: String
    let strCategory: String?
    var strInstructions: String?
    var strYoutube: String?

    var id: String { idMeal }
}

