//
//  HomeViewController.swift
//  NASA Photo Gallery App
//
//  Created by ViNEESH HS on 18/12/25.
//

import UIKit
import AVKit

@MainActor
final class HomeViewController: UIViewController {

    private let vm = APODViewModel()
    private let imageView = UIImageView()
    private let textView = UITextView()
    private let loader = UIActivityIndicatorView(style: .large)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "NASA APOD"
        setupUI()
        setupNav()
        loadAPOD(nil)
        print("APOD fetched:", vm.apod?.title ?? "nil")


    }

    private func setupNav() {
        navigationItem.rightBarButtonItems = [
            UIBarButtonItem(image: UIImage(systemName: "calendar"),
                            style: .plain,
                            target: self,
                            action: #selector(selectDate)),
            UIBarButtonItem(image: UIImage(systemName: "heart"),
                            style: .plain,
                            target: self,
                            action: #selector(favorite)),
            UIBarButtonItem(image: UIImage(systemName: "square.and.arrow.up"),
                            style: .plain,
                            target: self,
                            action: #selector(share))
        ]
    }

    private func setupUI() {
        imageView.contentMode = .scaleAspectFit
        imageView.isUserInteractionEnabled = true
        imageView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(showImage)))

        textView.isEditable = false

        let stack = UIStackView(arrangedSubviews: [imageView, textView])
        stack.axis = .vertical
        stack.translatesAutoresizingMaskIntoConstraints = false

        loader.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)
        view.addSubview(loader)

        NSLayoutConstraint.activate([
            imageView.heightAnchor.constraint(equalToConstant: 300),
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            stack.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            loader.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loader.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    private func loadAPOD(_ date: Date?) {
        loader.startAnimating()
        Task {
            do {
                try await vm.load(date: date)
                updateUI()
            } catch {
                showError(error.localizedDescription)
            }
            loader.stopAnimating()
        }
    }

    private func updateUI() {
        guard let apod = vm.apod else { return }

        textView.text = """
        \(apod.title)
        \(apod.date)

        \(apod.explanation)

        \(apod.copyright ?? "")
        """

        if apod.mediaType == "video" {
            let player = AVPlayer(url: URL(string: apod.url)!)
            let vc = AVPlayerViewController()
            vc.player = player
            present(vc, animated: true) { player.play() }
        } else {
            let key = NSURL(string: apod.url)!
            if let cached = ImageCache.shared.object(forKey: key) {
                imageView.image = cached
            } else {
                Task.detached {
                    if let data = try? Data(contentsOf: key as URL),
                       let img = UIImage(data: data) {
                        await ImageCache.shared.setObject(img, forKey: key)
                        await MainActor.run { self.imageView.image = img }
                    }
                }
            }
        }
    }

    @objc private func selectDate() {
        let picker = UIDatePicker()
        picker.datePickerMode = .date

        let alert = UIAlertController(title: "Select Date",
                                      message: "\n\n\n\n\n",
                                      preferredStyle: .actionSheet)
        alert.view.addSubview(picker)
        picker.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            picker.centerXAnchor.constraint(equalTo: alert.view.centerXAnchor),
            picker.topAnchor.constraint(equalTo: alert.view.topAnchor, constant: 40)
        ])

        alert.addAction(UIAlertAction(title: "Load", style: .default) { _ in
            self.loadAPOD(picker.date)
        })
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }

    @objc private func showImage() {
        guard let img = imageView.image else { return }
        present(ImageDetailViewController(image: img), animated: true)
    }

    @objc private func favorite() {
        if let apod = vm.apod {
            FavoritesManager.shared.toggle(apod)
        }
    }

    @objc private func share() {
        guard let img = imageView.image else { return }
        present(UIActivityViewController(activityItems: [img], applicationActivities: nil),
                animated: true)
    }

    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Error",
                                      message: message,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Retry", style: .default) { _ in
            self.loadAPOD(nil)
        })
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }
}
