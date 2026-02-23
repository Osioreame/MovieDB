//
//  MovieDBApp.swift
//  MovieDB
//
//  Created by Osioreame Ikiebe on 2026-01-06.
//

import SwiftUI
import SwiftData

@main
struct MovieDBApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Title.self) //Creates a swiftdata container that knows how to store & manage title objects
    }
}
