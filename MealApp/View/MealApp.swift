//
//  ContentView.swift
//  MealApp
//
//  Created by Fernanda Perovano on 29/07/25.
//

import SwiftUI

struct MealApp: View {
    @StateObject private var viewModel = MealViewModel()
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            VStack {
                TextField("Buscar prato...", text: $searchText, onCommit: {
                    viewModel.fetchMeals(searchText: searchText)
                })
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
                
                if viewModel.isLoading {
                    ProgressView("Carregando...")
                } else {
                    List(viewModel.meals) { meal in
                        NavigationLink(destination: MealDetailView(meal: meal)) {
                            HStack {
                                AsyncImage(url: URL(string: meal.strMealThumb)) { image in
                                    image.resizable()
                                } placeholder: {
                                    Color.gray.opacity(0.3)
                                }
                                .frame(width: 60, height: 60)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                
                                VStack(alignment: .leading) {
                                    Text(meal.strMeal)
                                        .font(.headline)
                                    if let category = meal.strCategory {
                                        Text(category)
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                    }
                                }
                            }
                        }
                    }
                    
                }
            }
            .navigationTitle("Receitas")
        }
        .onAppear {
            viewModel.fetchMeals()
        }
    }
}

#Preview {
    MealApp()
}
