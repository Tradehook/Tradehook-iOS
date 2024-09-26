

import Foundation
import WebKit

extension WKWebView {
    
    /*
     *  Function to load HTML content with header parameters
     */
    /// - Parameters:
    /// - fromString: html source in String
    func loadHTML(fromString: String) {
        
        let htmlString = """
        <html><header>
        <link rel="stylesheet" type="text/css" href="style.css">
        <meta name='viewport' content='width=device-width,initial-scale=1.0'/>
        <style>.container{width:100%;font-family:Arial;}</style>
        <script>document.ontouchmove = function(event) { event.preventDefault(); }</script><style>img {width:100%;height:auto;}</style></header><body>
        <div class="container">\(fromString)</div></body></html>
        """
        self.loadHTMLString(htmlString, baseURL: Bundle.main.bundleURL)
    }
    
    /// Enable scroll in Webview
    /// - Parameters: enabled: enable scroll by Bool
    func setScrollEnabled(enabled: Bool) {
        self.scrollView.isScrollEnabled = enabled
        self.scrollView.panGestureRecognizer.isEnabled = enabled
        self.scrollView.bounces = enabled
        
        for subview in self.subviews {
            if let subview = subview as? UIScrollView {
                subview.isScrollEnabled = enabled
                subview.bounces = enabled
                subview.panGestureRecognizer.isEnabled = enabled
            }
            
            for subScrollView in subview.subviews {
                if type(of: subScrollView) == NSClassFromString("WKContentView")! {
                    for gesture in subScrollView.gestureRecognizers! {
                        subScrollView.removeGestureRecognizer(gesture)
                    }
                }
            }
        }
    }
}
