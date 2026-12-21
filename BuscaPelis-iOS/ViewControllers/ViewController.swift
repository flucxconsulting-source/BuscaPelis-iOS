import UIKit

final class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate {
    @IBOutlet private weak var searchField: UITextField!
    @IBOutlet private weak var searchButton: UIButton!
    @IBOutlet private weak var tableView: UITableView!

    private let service = OMDbService()
    private var movies: [Movie] = []
    private var searchTask: Task<Void, Never>?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = String(localized: "Buscador de películas")
        searchField.placeholder = String(localized: "Introduce título")
        searchButton.setTitle(String(localized: "Buscar"), for: .normal)
        searchField.delegate = self
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 104
    }

    @IBAction private func searchTapped(_ sender: UIButton) {
        performSearch()
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        performSearch()
        return true
    }

    private func performSearch() {
        let query = searchField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        guard !query.isEmpty else {
            showMessage(String(localized: "Por favor, introduce un título"))
            return
        }
        searchField.resignFirstResponder()
        searchTask?.cancel()
        searchButton.isEnabled = false
        searchTask = Task { [weak self] in
            guard let self else { return }
            defer { self.searchButton.isEnabled = true }
            do {
                let results = try await service.search(title: query)
                guard !Task.isCancelled else { return }
                movies = results
                tableView.reloadData()
                if results.isEmpty {
                    showMessage(String(localized: "No se encontraron películas"))
                }
            } catch {
                guard !Task.isCancelled else { return }
                movies = []
                tableView.reloadData()
                showMessage(error.localizedDescription)
            }
        }
    }

    private func showMessage(_ message: String) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: String(localized: "Aceptar"), style: .default))
        present(alert, animated: true)
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        movies.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "MovieCell", for: indexPath) as? MovieCell else {
            return UITableViewCell()
        }
        cell.configure(with: movies[indexPath.row])
        return cell
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "ShowMovieDetail",
              let indexPath = tableView.indexPathForSelectedRow,
              let detail = segue.destination as? DetailViewController else { return }
        detail.imdbID = movies[indexPath.row].imdbID
        detail.movieTitle = movies[indexPath.row].title
    }
}
