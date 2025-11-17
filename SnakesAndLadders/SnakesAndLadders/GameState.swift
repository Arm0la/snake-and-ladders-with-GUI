//
//  GameState.swift
//  SnakesAndLadders
//
//  Created by Армен Оганесян on 16.11.2025.
//

import Foundation

struct GameState {
    let playersCount: Int
    let boardSize: Int
    
    private(set) var playerPositions: [Int] = []
    private(set) var snakes: [Int: Int] = [:]
    private(set) var ladders: [Int: Int] = [:]
    private(set) var currentPlayer = 0
    private(set) var isGameOver = false
    private(set) var winnerColor: String? = nil
    
    init(playersCount: Int = 3, boardSize: Int = 25) {
        self.playersCount = playersCount
        self.boardSize = boardSize
        
        generateBoard()
        
    }
    
    func rollDice() -> Int {
        return Int.random(in: 1...6)
    }
    
    func isPositionFree(_ position: Int) -> Bool {
        if snakes[position] != nil { return false }
        if ladders[position] != nil { return false }
        return true
    }
    
    mutating func generateSnakes() {
        let snakeCount = Int.random(in: 4...6)
        var generatedSnakes = 0
        
        while generatedSnakes < snakeCount {
            let start = Int.random(in: 10...boardSize - 1)
            let end = Int.random(in: 1...start - 3)
            
            if isPositionFree(start) && isPositionFree(end) {
                snakes[start] = end
                generatedSnakes += 1
            }
        }
    }
    
    mutating func generateLadders() {
        let ladderCount = Int.random(in: 4...6)
        var generatedLadders = 0
        
        while generatedLadders < ladderCount {
            let start = Int.random(in: 1...boardSize - 8)
            let end = Int.random(in: start + 3...boardSize)
            
            if isPositionFree(start) && isPositionFree(end) {
                ladders[start] = end
                generatedLadders += 1
            }
        }
    }
    
    mutating func generateBoard() {
        currentPlayer = 0
        isGameOver = false
        
        playerPositions = Array(repeating: 1, count: playersCount)
        
        snakes.removeAll()
        ladders.removeAll()
        
        generateSnakes()
        generateLadders()
    }
    
    func colorForPlayer(_ index: Int) -> String {
        switch index {
        case 0: return NSLocalizedString("color_red", comment: "")
        case 1: return NSLocalizedString("color_blue", comment: "")
        case 2: return NSLocalizedString("color_green", comment: "")
        case 3: return NSLocalizedString("color_orange", comment: "")
        case 4: return NSLocalizedString("color_purple", comment: "")
        case 5: return NSLocalizedString("color_pink", comment: "")
        default: return ""
        }
    }
        
    mutating func makeMove() -> String {
        if isGameOver {
            return NSLocalizedString("game_over", comment: "")
        }
        
        let playerIndex = currentPlayer
        let playerColor = colorForPlayer(playerIndex)
        let diceRoll = rollDice()
        
        var message = String(
            format: NSLocalizedString("roll_message", comment: ""),
            playerColor, diceRoll
        )
        
        let newPosition = playerPositions[playerIndex] + diceRoll
        
        if newPosition > boardSize {
            message += String(
                format: NSLocalizedString("too_big_roll", comment: ""),
                playerColor
            )
            currentPlayer = (currentPlayer + 1) % playersCount
            return message
        }
        
        playerPositions[playerIndex] = newPosition
        message += String(
            format: NSLocalizedString("move_message", comment: ""),
            playerColor, newPosition
        )
        
        if let ladderEnd = ladders[newPosition] {
            playerPositions[playerIndex] = ladderEnd
            message += String(
                format: NSLocalizedString("ladder_message", comment: ""),
                playerColor, ladderEnd
            )
        }
        
        if let snakeEnd = snakes[newPosition] {
            playerPositions[playerIndex] = snakeEnd
            message += String(
                format: NSLocalizedString("snake_message", comment: ""),
                playerColor, snakeEnd
            )
        }
        
        if playerPositions[playerIndex] == boardSize {
            isGameOver = true
            winnerColor = playerColor
            
            if let winner = winnerColor {
                message += String(
                    format: NSLocalizedString("winner_message", comment: ""),
                    winner
                )
            }
            return message
        }
        
        currentPlayer = (currentPlayer + 1) % playersCount
        return message
    }

}
