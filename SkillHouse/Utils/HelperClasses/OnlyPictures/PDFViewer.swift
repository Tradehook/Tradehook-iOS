//
//  PDFViewer.swift
//  FSI
//
//  Created by Jaykumar on 26/03/24.
//

import UIKit
import PDFKit

class PDFViewer: UIViewController {

    var pdfView: PDFView!
    var pdfURL: URL?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupPDFView()
        loadPDF()
    }

    private func setupPDFView() {
        pdfView = PDFView()
        pdfView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(pdfView)
        
        NSLayoutConstraint.activate([
            pdfView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            pdfView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            pdfView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            pdfView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
        
        pdfView.autoScales = true
    }

    private func loadPDF() {
        guard let pdfURL = pdfURL, let document = PDFDocument(url: pdfURL) else { return }
        pdfView.document = document
    }

}
