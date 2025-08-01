//
//  MealViewModel.swift
//  MealApp
//
//  Created by Fernanda Perovano on 29/07/25.
//

import Foundation

class MealViewModel: ObservableObject {
    @Published var meals: [Meal] = []
    @Published var isLoading = false
    private let apiService: MealAPIServiceProtocol

    init(apiService: MealAPIServiceProtocol = MealAPIService()) {
        self.apiService = apiService
    }

    func fetchMeals(searchText: String = "chicken") {
        isLoading = true

        apiService.fetchMeals(searchText: searchText) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let meals):
                    self?.meals = meals
                case .failure(let error):
                    print("Erro ao buscar refeições: \(error.localizedDescription)")
                }
            }
        }
    }
}


