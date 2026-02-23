//
//  ContentView.swift
//  MovieDB
//
//  Created by Osioreame Ikiebe on 2026-01-06.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab(Constants.homeString, systemImage: Constants.homeIconString){
                HomeView()
            }
            Tab(Constants.upcomingString, systemImage: Constants.upcomingIconString){
                UpcomingView()
            }
            Tab(Constants.searchString, systemImage: Constants.searchIconString){
                SearchView()
            }
            Tab(Constants.downloadString, systemImage: Constants.downloadIconString){
                DownloadView()
            }
        }
        
    }
}

#Preview {
    ContentView()
}
