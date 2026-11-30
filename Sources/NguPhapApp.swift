import SwiftUI
import WebKit

// Ứng dụng iOS bọc giao diện web (Web/index.html) trong WKWebView.
// Toàn bộ nội dung nằm trong app nên chạy offline 100%.
// Tiến độ học được lưu vào Documents/progress.json (bền vững hơn localStorage).

@main
struct NguPhapApp: App {
    var body: some Scene {
        WindowGroup {
            WebView()
                .ignoresSafeArea()
        }
    }
}

final class ProgressStore: NSObject, WKScriptMessageHandler {
    static let fileURL: URL = FileManager.default
        .urls(for: .documentDirectory, in: .userDomainMask)[0]
        .appendingPathComponent("progress.json")

    func load() -> String? {
        try? String(contentsOf: ProgressStore.fileURL, encoding: .utf8)
    }

    func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
        guard let json = message.body as? String else { return }
        try? json.write(to: ProgressStore.fileURL, atomically: true, encoding: .utf8)
    }
}

struct WebView: UIViewRepresentable {
    private let store = ProgressStore()

    func makeUIView(context: Context) -> WKWebView {
        let controller = WKUserContentController()
        controller.add(store, name: "store")

        // Nạp tiến độ đã lưu vào trang trước khi script của trang chạy.
        if let saved = store.load(),
           let data = try? JSONSerialization.data(withJSONObject: [saved]),
           let literal = String(data: data, encoding: .utf8) {
            let js = "window.__NATIVE_STATE = \(literal)[0];"
            controller.addUserScript(WKUserScript(source: js, injectionTime: .atDocumentStart, forMainFrameOnly: true))
        }

        let config = WKWebViewConfiguration()
        config.userContentController = controller
        config.websiteDataStore = .default()

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.isOpaque = false
        webView.backgroundColor = .systemBackground
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.allowsBackForwardNavigationGestures = false

        if let url = Bundle.main.url(forResource: "index", withExtension: "html", subdirectory: "Web") {
            webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
