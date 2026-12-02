import SwiftUI
import WebKit

@main
struct MarinieCityApp: App {
    var body: some Scene {
        WindowGroup {
            GameView()
                .ignoresSafeArea()
                .statusBarHidden(true)
                .persistentSystemOverlays(.hidden)
        }
    }
}

struct GameView: UIViewRepresentable {
    private let gameURL = URL(string: "https://marinie-city-game.dearberry1024.chatgpt.site")!

    func makeCoordinator() -> Coordinator { Coordinator(gameURL: gameURL) }

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        let view = WKWebView(frame: .zero, configuration: configuration)
        view.navigationDelegate = context.coordinator
        view.scrollView.contentInsetAdjustmentBehavior = .never
        view.scrollView.bounces = false
        view.load(URLRequest(url: gameURL))
        return view
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKNavigationDelegate {
        let gameURL: URL
        init(gameURL: URL) { self.gameURL = gameURL }

        func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
            guard (error as NSError).code != NSURLErrorCancelled else { return }
            let html = """
            <meta name="viewport" content="width=device-width,initial-scale=1">
            <body style="background:#101a24;color:white;font:18px system-ui;text-align:center;padding:8vh">
            <h1>Marinie City</h1><p>Check your connection to open the game.</p>
            <a style="color:#99e9eb" href="\(gameURL.absoluteString)">Try again</a></body>
            """
            webView.loadHTMLString(html, baseURL: nil)
        }
    }
}
