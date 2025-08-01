//
//  MealAPIService.swift
//  MealApp
//
//  Created by Fernanda Perovano on 29/07/25.
//

import Foundation

protocol MealAPIServiceProtocol {
    func fetchMeals(searchText: String, completion: @escaping (Result<[Meal], Error>) -> Void)
}

class MealAPIService: MealAPIServiceProtocol {
    func fetchMeals(searchText: String, completion: @escaping (Result<[Meal], Error>) -> Void) {
        guard let url = URL(string: "https://www.themealdb.com/api/json/v1/1/search.php?s=\(searchText)") else {
            completion(.failure(URLError(.badURL)))
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let data = data {
                do {
                    let decoded = try JSONDecoder().decode(MealResponse.self, from: data)
                    let meals = decoded.meals ?? []
                    completion(.success(meals))
                } catch {
                    completion(.failure(error))
                }
            } else if let error = error {
                completion(.failure(error))
            }
        }.resume()
    }
}

