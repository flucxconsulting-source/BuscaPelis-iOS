import Foundation

enum OMDbError: LocalizedError {
    case invalidResponse
    case api(String)

    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return String(localized: "Error en la respuesta del servidor")
        case .api(let message):
            return message
        }
    }
}

struct OMDbService {
    private let apiKey = "9772202e"

    func search(title: String) async throws -> [Movie] {
        let response: SearchResponse = try await request(query: "s", value: title)
        guard response.succeeded == "True" else {
            throw OMDbError.api(response.error ?? String(localized: "No se encontraron películas"))
        }
        return response.movies ?? []
    }

    func detail(imdbID: String) async throws -> MovieDetail {
        let response: MovieDetail = try await request(query: "i", value: imdbID)
        guard response.succeeded == "True" else {
            throw OMDbError.api(response.error ?? String(localized: "No se pudo obtener el detalle de la película"))
        }
        return response
    }

    private func request<T: Decodable>(query: String, value: String) async throws -> T {
        guard var components = URLComponents(string: "https://www.omdbapi.com/") else { throw OMDbError.invalidResponse }
        components.queryItems = [
            URLQueryItem(name: query, value: value),
            URLQueryItem(name: "apikey", value: apiKey)
        ]
        guard let url = components.url else { throw OMDbError.invalidResponse }
        let (data, response) = try await URLSession.shared.data(from: url)
        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            throw OMDbError.invalidResponse
        }
        return try JSONDecoder().decode(T.self, from: data)
    }
}
