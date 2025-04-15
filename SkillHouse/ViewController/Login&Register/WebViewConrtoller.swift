//
//  WebViewConrtoller.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 12/12/24.
//

import UIKit
import WebKit

class WebViewConrtoller: UIViewController,WKNavigationDelegate {

    @IBOutlet weak var webHoldView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var holdView: UIView!
    
    var sideMenuType : SideMenuWebViewOption = .terms
    var webView: WKWebView!
    var urlString = "https://tradehook.com.au"
    var sourceView = ""

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    
    func setupUI () {
        holdView.layer.cornerRadius = 30
        holdView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        titleLabel.font = UIFont().Bold(for: FontSize.size_16)
        
        if sideMenuType == .aboutus {
            titleLabel.text = "ABOUT_US".localized
            urlString = "https://tradehook.com.au/mobile/aboutus"
        } else if sideMenuType == .contactus {
            urlString = "https://tradehook.com.au/mobile/contactus"
        } else if sideMenuType == .help {
            titleLabel.text = "HELP_FEEDBACK".localized
            urlString = "https://docs.google.com/forms/d/e/1FAIpQLSeqGUicas219VNHvdC_5F2RdwYqIYA5U_AdSTiVKo2FwWSRJg/viewform"
        } else if sideMenuType == .privacy {
            titleLabel.text = "PRIVACY_POLICY".localized
            urlString = "https://www.tradehook.com.au/mobile/privacy"
        } else {
            titleLabel.text = "TERMS_CONDITIONS".localized
            urlString = "https://tradehook.com.au/mobile/terms"
        }
        
        DispatchQueue.main.async {
            self.webView = WKWebView(frame: self.webHoldView.bounds)
            self.webView.navigationDelegate = self
            self.webHoldView.addSubview(self.webView)
            showLoder()
            if let url = URL(string: self.urlString) {
                self.webView.load(URLRequest(url: url))
            }
        }
    }
    
    
    
    @IBAction func backButtonAction(_ sender: Any) {
        if sourceView == "Register" {
            self.navigationController?.popViewController(animated: true)
        } else {
            for controller in self.navigationController!.viewControllers as Array {
                if controller.isKind(of: TabbarViewController.self) {
                    self.navigationController!.popToViewController(controller, animated: true)
                    break
                }
            }
        }
    }
    
    // WKNavigationDelegate Methods
       func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {           print("Started loading the page")
       }

       func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
           hideLoader()
           print("Finished loading the page")
       }

       func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
           hideLoader()
           print("Failed to load the page: \(error.localizedDescription)")
       }
    
}
