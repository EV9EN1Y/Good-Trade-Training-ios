//
//  WebTrading(View)ViewController.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 22.10.2024.
//
import UIKit
import WebKit

class WebTrading_View_ViewController: BaseViewController {

    let webView = WKWebView()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white
        setupWebView()
        loadTradingViewWidget()
        appendHeader() // добавляем верхнюю шапку
        appendFooter() // добавляем футер
    }

    private func setupWebView() {
        view.addSubview(webView)
        webView.translatesAutoresizingMaskIntoConstraints = false
        
        webView.scrollView.isScrollEnabled = false // нельзя прокрутить

        
        NSLayoutConstraint.activate([
            webView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: -5),
            webView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 5),
            webView.topAnchor.constraint(equalTo: view.topAnchor, constant: 88),
            webView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -65)
        ])
        
    }

    // Загрузка HTML-кода виджета
    private func loadTradingViewWidget() {
        let html = """
        <!DOCTYPE html>
        <html lang="ru">
        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>TradingView and CryptoCompare</title>
            <style>
                html, body {
                    height: 100%;
                    margin: 0;
                    padding: 0;
                }
                .tradingview-widget-container {
                    height: 100%;
                    width: 100%;
                }
        .blue-text {
                    font-size: 20px;
        color: white;
        }
            </style>
        </head>
        <body>
            <!-- TradingView Widget BEGIN -->
            <div class="tradingview-widget-container">
                <div class="tradingview-widget-container__widget" style="height:100%;width:100%"></div>
                <div class="tradingview-widget-copyright">
                    <a href="https://ru.tradingview.com/" rel="noopener nofollow" target="_blank">
                        <span class="blue-text"></span>
                    </a>
                </div>
                <script type="text/javascript" src="https://s3.tradingview.com/external-embedding/embed-widget-advanced-chart.js" async>
                {
                    "autosize": true,
                    "symbol": "BINANCE:BTCUSDT",
                    "interval": "240",
                    "timezone": "Etc/UTC",
                    "theme": "light",
                    "style": "1",
                    "locale": "ru",
                    "gridColor": "rgba(255, 255, 255, 0.06)",
                    "withdateranges": true,
                    "allow_symbol_change": true,
                    "calendar": false,
                    "support_host": "https://www.tradingview.com"
                }
                </script>
            </div>
            <!-- TradingView Widget END -->
        </body>
        </html>
        """
        
        webView.loadHTMLString(html, baseURL: nil)
    }
}
    
    
    
    
    

