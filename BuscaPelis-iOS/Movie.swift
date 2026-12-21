import Foundation

struct SearchResponse: Decodable {
    let movies: [Movie]?
    let succeeded: String
    let error: String?

    enum CodingKeys: String, CodingKey {
        case movies = "Search"
        case succeeded = "Response"
        case error = "Error"
    }
}

struct Movie: Decodable {
    let title: String
    let year: String
    let imdbID: String
    let poster: String

    enum CodingKeys: String, CodingKey {
        case title = "Title"
        case year = "Year"
        case imdbID
        case poster = "Poster"
    }
}

struct MovieDetail: Decodable {
    let title: String?
    let year: String?
    let poster: String?
    let plot: String?
    let runtime: String?
    let director: String?
    let genre: String?
    let country: String?
    let succeeded: String
    let error: String?

    enum CodingKeys: String, CodingKey {
        case title = "Title"
        case year = "Year"
        case poster = "Poster"
        case plot = "Plot"
        case runtime = "Runtime"
        case director = "Director"
        case genre = "Genre"
        case country = "Country"
        case succeeded = "Response"
        case error = "Error"
    }
}
