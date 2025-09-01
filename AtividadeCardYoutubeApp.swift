//
//  AtividadeCardYoutubeApp.swift
//  AtividadeCardYoutube
//
//  Created by COTEMIG on 01/09/25.
//

import SwiftUI

@main
struct AtividadeCardYoutubeApp: App {
    var body: some Scene {
        WindowGroup {
            contentView()
        }
    }
}

struct VideoInfo {
    let thumbnailName: String
    let avatarName: String
    let title: String
    let channelName: String
    let views: String
    let uploadDate: String
}


struct VideoComponentView: View {
    
    let video: VideoInfo
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            Image(video.thumbnailName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .cornerRadius(12)

       
            HStack(alignment: .top, spacing: 12) {
                
                Image(video.avatarName)
                    .resizable()
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())

                
                VStack(alignment: .leading, spacing: 4) {
               
                    Text(video.title)
                        .font(.headline)
                        .foregroundColor(.primary)
                        .lineLimit(2)

                   
                    Text("\(video.channelName) • \(video.views) • \(video.uploadDate)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding()
    }
}


struct contentView: View {
    

    let primeiroVideo = VideoInfo(
        thumbnailName: "thumbnail",
        avatarName: "avatar",
        title: "LEGO BATMAN 3 SERÁ O MELHOR JOGO DA HISTORIA? ",
        channelName: "ArthurGamer-Br",
        views: "100 mil visualizações",
        uploadDate: "há 20 horas"
    )

    let segundoVideo = VideoInfo(
        thumbnailName: "thumbnail2",
        avatarName: "avatar2",
        title: "Todos os personagens de Lego BatMan",
        channelName: "LEGO DC",
        views: "100 Milhões de visualizacões",
        uploadDate: "há 12 anos "
    )
    
    var body: some View {
       
        ScrollView {
         
            VStack(spacing: 20) {

                VideoComponentView(video: primeiroVideo)
                
                
                VideoComponentView(video: segundoVideo)
                
            }
        }
    }
}

struct contentView_Previews: PreviewProvider {
    static var previews: some View {
        contentView()
    }
}
