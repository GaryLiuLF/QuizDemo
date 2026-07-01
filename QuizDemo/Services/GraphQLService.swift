//
//  GraphQLService.swift
//  QuizDemo
//
//  Created by 刘林飞 on 2026/6/30.
//

import Foundation

enum GraphQLServiceError: LocalizedError {
    case invalidResponse
    case serverError(String)

    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "Invalid server response."
        case .serverError(let message):
            return message
        }
    }
}

final class GraphQLService {
    static let shared = GraphQLService()

    private let endpoint = URL(string: "https://beta.pokeapi.co/graphql/v1beta")!

    private init() {}

    func perform<T: Decodable>(query: String, variables: [String: Any] = [:]) async throws -> T {
        var request = URLRequest(url: endpoint)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        var body: [String: Any] = ["query": query]
        if !variables.isEmpty {
            body["variables"] = variables
        }
        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, _) = try await URLSession.shared.data(for: request)
        let wrapper = try JSONDecoder().decode(GraphQLResponseWrapper<T>.self, from: data)

        if let errors = wrapper.errors, !errors.isEmpty {
            throw GraphQLServiceError.serverError(errors.map(\.message).joined(separator: ", "))
        }

        guard let payload = wrapper.data else {
            throw GraphQLServiceError.invalidResponse
        }

        return payload
    }
}

private struct GraphQLResponseWrapper<T: Decodable>: Decodable {
    let data: T?
    let errors: [GraphQLErrorItem]?
}

private struct GraphQLErrorItem: Decodable {
    let message: String
}
