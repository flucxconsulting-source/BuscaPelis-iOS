import UIKit

extension UIImageView {
    func loadPoster(from address: String?) {
        image = UIImage(systemName: "film")
        guard let address, address != "N/A", let url = URL(string: address) else {
            layer.name = nil
            return
        }

        // A reused cell must not show a poster from an older request.
        layer.name = address
        Task { [weak self] in
            guard let (data, response) = try? await URLSession.shared.data(from: url),
                  (response as? HTTPURLResponse)?.statusCode == 200,
                  let poster = UIImage(data: data) else { return }
            await MainActor.run {
                guard self?.layer.name == address else { return }
                self?.image = poster
            }
        }
    }
}
