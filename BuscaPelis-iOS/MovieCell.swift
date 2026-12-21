import UIKit

final class MovieCell: UITableViewCell {
    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var yearLabel: UILabel!

    func configure(with movie: Movie) {
        titleLabel.text = movie.title
        yearLabel.text = movie.year
        posterImageView.loadPoster(from: movie.poster)
        accessibilityLabel = "\(movie.title), \(movie.year)"
    }
}
