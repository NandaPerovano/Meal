//
//  MealDetailView.swift
//  MealApp
//
//  Created by Fernanda Perovano on 29/07/25.
//

import SwiftUI

struct MealDetailView: View {
    let meal: Meal

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: URL(string: meal.strMealThumb)) { image in
                    image.resizable()
                        .scaledToFit()
                        .cornerRadius(12)
                } placeholder: {
                    Color.gray.opacity(0.3)
                }
                .frame(height: 200)

                Text(meal.strMeal)
                    .font(.title)
                    .bold()

                if let category = meal.strCategory {
                    Text("Categoria: \(category)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                if let instructions = meal.strInstructions {
                    Text("Instruções:")
                        .font(.headline)
                    Text(instructions)
                        .font(.body)
                }

                if let youtube = meal.strYoutube, let url = URL(string: youtube) {
                    Link("Ver vídeo no YouTube", destination: url)
                        .font(.body)
                        .foregroundColor(.blue)
                }
            }
            .padding()
        }
        .navigationTitle("Detalhes")
        .navigationBarTitleDisplayMode(.inline)
    }
}

