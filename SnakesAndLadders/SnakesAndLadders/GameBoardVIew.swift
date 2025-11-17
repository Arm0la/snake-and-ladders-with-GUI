//
//  GameBoardVIew.swift
//  SnakesAndLadders
//
//  Created by Армен Оганесян on 17.11.2025.
//

import SwiftUI

struct GameBoardView: View {
    @Binding var game: GameState
    @State var rowCount = 1
    private var columns: [GridItem] {
        Array(repeating: GridItem(.flexible(), spacing: 4), count: 5)
    }
    
    var body: some View {
        
        LazyVGrid(columns: columns, spacing: 4) {
            ForEach((1...game.boardSize).reversed(), id: \.self) { position in
                cellView(for: position)
            }
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: game.playerPositions)
        .padding()
    }
    
    @ViewBuilder
    private func cellView(for position: Int) -> some View {
        let playersHere = playersOnCell(position)
        let isSnakeStart = game.snakes[position] != nil
        let isLadderStart = game.ladders[position] != nil
        
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(.systemGray6))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                )
                .aspectRatio(1, contentMode: .fit)
            
            VStack(spacing: 2) {
                Text("\(position)")
                    .font(.caption)
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                
                Spacer()
                
                if isSnakeStart {
                    Text("🐍")
                        .font(.title3)
                } else if isLadderStart {
                    Text("🪜")
                        .font(.title3)
                }
                
                if !playersHere.isEmpty {
                    HStack(spacing: 2) {
                        ForEach(playersHere, id: \.self) { playerIndex in
                            Circle()
                                .fill(colorForPlayer(playerIndex))
                                .frame(width: 10, height: 10)
                        }
                    }
                }
            }
            .padding(4)
        }
    }
    
    private func playersOnCell(_ position: Int) -> [Int] {
        var result: [Int] = []
        for i in 0..<game.playersCount {
            if game.playerPositions[i] == position {
                result.append(i)
            }
        }
        return result
    }
    
    func colorForPlayer(_ index: Int) -> Color {
        switch index {
        case 0: return .red
        case 1: return .blue
        case 2: return .green
        case 3: return .orange
        case 4: return .purple
        case 5: return .pink
        default: return .black
        }
    }
}
