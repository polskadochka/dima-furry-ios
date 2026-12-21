import SwiftUI
import WebKit
struct GameView: UIViewRepresentable {
 func makeUIView(context: Context) -> WKWebView {
  let config = WKWebViewConfiguration()
  config.allowsInlineMediaPlayback = true
  let view = WKWebView(frame: .zero, configuration: config)
  view.isOpaque = false
  view.backgroundColor = UIColor(red: 16/255, green: 26/255, blue: 45/255, alpha: 1)
  view.scrollView.isScrollEnabled = false
  view.scrollView.bounces = false
  view.scrollView.contentInsetAdjustmentBehavior = .never
  if let url = Bundle.main.url(forResource: "index", withExtension: "html", subdirectory: "Resources") {
   view.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
  } else { view.loadHTMLString("<body style='background:#101a2d;color:white'>Game resources missing</body>", baseURL:nil) }
  return view
 }
 func updateUIView(_ uiView: WKWebView, context: Context) {}
}