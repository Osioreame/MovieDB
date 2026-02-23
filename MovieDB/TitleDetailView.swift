//
//  TitleDetailView.swift
//  MovieDB
//
//  Created by Osioreame Ikiebe on 2026-01-26.
//

import SwiftUI
import SwiftData

struct TitleDetailView: View {
    @Environment(\.dismiss) var dismiss //provides access to this views disnmiss action
    let title: Title
    var titleName: String {
        return (title.name ?? title.title) ?? "" //test for both movie and tv titles
    }
    let viewModel = ViewModel() //controls the ui depending on the api call result
    @Environment(\.modelContext) var modelContext
    
    var body: some View {
        GeometryReader { geometry in
            switch viewModel.videoIdStatus {
            case .notStarted:
                EmptyView()
            case .fetching:
                ProgressView()
                    .frame(width: geometry.size.width, height: geometry.size.height)
            case .success:
                ScrollView {
                    LazyVStack(alignment: .leading) {
                        YoutubePlayer(videoId: viewModel.videoId)
                            .aspectRatio(1.3, contentMode: .fit)
                        
                        Text(titleName)
                            .bold()
                            .font(.title2)
                            .padding(5)
                        Text(title.overview ?? "")
                            .padding(5)
                        
                        HStack {
                            //add spacers to center the button
                            Spacer()
                            
                            //Download button
                            Button {
                                //validate title and save
                                let saveTitle = title
                                saveTitle.title = titleName
                                modelContext.insert(saveTitle)
                                try? modelContext.save()
                                dismiss()
                            } label: {
                                Text(Constants.downloadString)
                                    .ghostButton()
                            }
                            
                            Spacer()
                        }
                        
                    }
                }
            case .failed(let underlyingError):
                Text(underlyingError.localizedDescription)
                    .errorMessage()
                    .frame(width: geometry.size.width, height: geometry.size.height)
            }
        }
        .task {
            await viewModel.getVideoId(for: titleName)
        }
    }
}

#Preview {
    TitleDetailView(title: Title.previewTitles[0])
}
