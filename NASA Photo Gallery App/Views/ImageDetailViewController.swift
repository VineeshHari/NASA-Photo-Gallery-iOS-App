//
//  ImageDetailViewController.swift
//  NASA Photo Gallery App
//
//  Created by ViNEESH HS on 19/12/25.
//

import UIKit

final class ImageDetailViewController: UIViewController, UIScrollViewDelegate {

    private let image: UIImage

    init(image: UIImage) {
        self.image = image
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .black

        let scrollView = UIScrollView(frame: view.bounds)
        scrollView.minimumZoomScale = 1
        scrollView.maximumZoomScale = 4
        scrollView.delegate = self

        let imageView = UIImageView(image: image)
        imageView.contentMode = .scaleAspectFit
        imageView.frame = scrollView.bounds

        scrollView.addSubview(imageView)
        view.addSubview(scrollView)
    }

    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        scrollView.subviews.first
    }
}
