import UIKit

enum BannerPresenter {
    static func present(over hostView: UIView, text: String) {
        let banner = BannerView(text: text)
        banner.translatesAutoresizingMaskIntoConstraints = false
        banner.alpha = 0

        hostView.addSubview(banner)
        let topAnchor = banner.topAnchor.constraint(equalTo: hostView.topAnchor, constant: 8)
        NSLayoutConstraint.activate([
            topAnchor,
            banner.centerXAnchor.constraint(equalTo: hostView.centerXAnchor),
            banner.widthAnchor.constraint(lessThanOrEqualTo: hostView.widthAnchor, multiplier: 0.96)
        ])

        hostView.layoutIfNeeded()
        UIView.animate(withDuration: 0.2, animations: {
            banner.alpha = 1
        }) { _ in
            UIView.animate(withDuration: 0.2, delay: 2.0, options: [], animations: {
                banner.alpha = 0
            }, completion: { _ in
                banner.removeFromSuperview()
            })
        }
    }
}
