//
//  YoutubePlayer.swift
//  MovieDB
//
//  Created by Osioreame Ikiebe on 2026-01-27.
//

import WebKit
import SwiftUI

struct YoutubePlayer: UIViewRepresentable {
    
    let webView = WKWebView()
    let videoId: String
    let youtubeBaseURL = APIConfig.shared?.youtubeBaseURL
    
    func makeUIView(context: Context) -> some UIView {
        webView
    }
    
    func updateUIView(_ uiView: UIViewType, context: Context) {
        //unwrap url sting from the apiconfig and convert that to a url
        guard let baseURLString = youtubeBaseURL,
              let baseURL = URL(string: baseURLString) else {return}
        let fullURL = baseURL.appending(path: videoId)
        print(fullURL)
        webView.load(URLRequest(url: fullURL))
    }
}
