//
//  DownloadView.swift
//  MovieDB
//
//  Created by Osioreame Ikiebe on 2026-02-18.
//

import SwiftUI
import SwiftData

struct DownloadView: View {
    @Query(sort: \Title.title) var savedTitles: [Title] // Tells swiftdata to fetch all saved titles in alphabetical order and update list when db changes 
    
    var body: some View {
        NavigationStack {
            if savedTitles.isEmpty {
                Text("No downloads")
                    .padding()
                    .font(.title3)
                    .bold()
            } else {
                VerticalListView(titles: savedTitles, canDelete: true)
            }
        }
    }
}

#Preview {
    DownloadView()
}
