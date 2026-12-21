import UIKit

final class DetailViewController: UIViewController {
    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var yearLabel: UILabel!
    @IBOutlet private weak var plotLabel: UILabel!
    @IBOutlet private weak var runtimeLabel: UILabel!
    @IBOutlet private weak var directorLabel: UILabel!
    @IBOutlet private weak var genreLabel: UILabel!
    @IBOutlet private weak var countryLabel: UILabel!

    var imdbID: String?
    var movieTitle: String?

    private let service = OMDbService()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = movieTitle ?? String(localized: "Detalle")
        guard let imdbID else {
            showError(String(localized: "Identificador de película no válido"))
            return
        }
        Task { [weak self] in
            guard let self else { return }
            do {
                let movie = try await service.detail(imdbID: imdbID)
                display(movie)
            } catch {
                showError(error.localizedDescription)
            }
        }
    }

    private func display(_ movie: MovieDetail) {
        let unavailable = String(localized: "N/D")
        titleLabel.text = movie.title ?? unavailable
        yearLabel.text = String(localized: "Año:") + " " + (movie.year ?? unavailable)
        plotLabel.text = String(localized: "Sinopsis:") + " " + (movie.plot ?? unavailable)
        runtimeLabel.text = String(localized: "Duración:") + " " + (movie.runtime ?? unavailable)
        directorLabel.text = String(localized: "Director:") + " " + (movie.director ?? unavailable)
        genreLabel.text = String(localized: "Género:") + " " + (movie.genre ?? unavailable)
        countryLabel.text = String(localized: "País:") + " " + (movie.country ?? unavailable)
        posterImageView.loadPoster(from: movie.poster)
    }

    private func showError(_ message: String) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: String(localized: "Aceptar"), style: .default))
        present(alert, animated: true)
    }
}
