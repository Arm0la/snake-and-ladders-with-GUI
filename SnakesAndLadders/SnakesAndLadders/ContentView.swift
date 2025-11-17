//
//  ContentView.swift
//  SnakesAndLadders
//
//  Created by Армен Оганесян on 15.11.2025.
//

import SwiftUI

struct ContentView: View {
    enum Screen {
        case menu
        case game
        case settings
        case statistics
    }
    
    // MARK: - User Defaults
    @AppStorage("gamesPlayed") private var gamesPlayed: Int = 0
    @AppStorage("winsRed")    private var winsRed: Int = 0
    @AppStorage("winsBlue")   private var winsBlue: Int = 0
    @AppStorage("winsGreen")  private var winsGreen: Int = 0
    @AppStorage("winsOrange") private var winsOrange: Int = 0
    @AppStorage("winsPurple") private var winsPurple: Int = 0
    @AppStorage("winsPink")   private var winsPink: Int = 0
    
    // MARK: - Свойства
    @State private var game = GameState()
    @State private var selectedPlayersCount: Int = 2
    @State private var lastMessage = ""
    @State private var currentScreen = Screen.menu
    
    let columns = Array(repeating: GridItem(.flexible()), count: 5)
    
    var body: some View {
        switch currentScreen {
        // MARK: - Menu
        case .menu:
            VStack {
                Text(String(localized: "menu_title"))
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top, 30)
                
                Button(String(localized: "play_button")) {
                    game = GameState(playersCount: selectedPlayersCount)
                    lastMessage = ""
                    currentScreen = .game
                }
                .frame(maxWidth: .infinity)
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .buttonBorderShape(.roundedRectangle(radius: 12))
                .font(.title)
                .padding(.top, 250)
                
                Button(String(localized: "settings_button")) {
                    currentScreen = .settings
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .buttonBorderShape(.roundedRectangle(radius: 12))
                .font(.title)
                
                Button(String(localized: "statistics_button")) {
                    currentScreen = .statistics
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .buttonBorderShape(.roundedRectangle(radius: 12))
                .font(.title)
                
                Spacer()
            }
            
        // MARK: - Game
        case .game:
            VStack {
                Text(lastMessage)
                    .font(.caption)
                    .padding(.horizontal)
                
                Spacer()
                
                GameBoardView(game: $game)
                
                Button(String(localized: "dice_button")) {
                    lastMessage = game.makeMove()
                    
                    if game.isGameOver, let winner = game.winnerColor {
                        gamesPlayed += 1
                        
                        switch winner {
                        case NSLocalizedString("color_red", comment: ""):    winsRed += 1
                        case NSLocalizedString("color_blue", comment: ""):   winsBlue += 1
                        case NSLocalizedString("color_green", comment: ""):  winsGreen += 1
                        case NSLocalizedString("color_orange", comment: ""): winsOrange += 1
                        case NSLocalizedString("color_purple", comment: ""): winsPurple += 1
                        case NSLocalizedString("color_pink", comment: ""):   winsPink += 1
                        default: break
                        }
                    }
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.roundedRectangle)
                .controlSize(.large)
                .font(.title2)
                .padding()
                .disabled(game.isGameOver)
                
                if game.isGameOver {
                    Button(String(localized: "new_game")) {
                        lastMessage = ""
                        game = GameState(playersCount: selectedPlayersCount)
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.roundedRectangle)
                    .controlSize(.large)
                    .font(.title2)
                    .padding()
                    
                    Button(String(localized: "back_to_menu")) {
                        currentScreen = .menu
                    }
                    .font(.title3)
                    .padding(.bottom)
                }
            }
            .padding()
            
        // MARK: - Settings
        case .settings:
            VStack {
                Spacer()
                
                Text(
                    String(
                        format: String(localized: "settings_players"),
                        selectedPlayersCount
                    )
                )
                .font(.title2)
                .padding(.bottom, 8)
                
                Stepper(
                    "",
                    value: $selectedPlayersCount,
                    in: 2...6
                )
                .labelsHidden()
                .padding(.horizontal, 40)
                
                Spacer()
                
                Button(String(localized: "back_to_menu")) {
                    currentScreen = .menu
                }
                .font(.title2)
                .padding()
            }
            
        // MARK: - Statistics
        case .statistics:
            VStack {
                Spacer()
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(String(format: String(localized: "stats_games_played"),
                                gamesPlayed))
                    Text(String(format: String(localized: "stats_red_wins"),
                                winsRed))
                    Text(String(format: String(localized: "stats_blue_wins"),
                                winsBlue))
                    Text(String(format: String(localized: "stats_green_wins"),
                                winsGreen))
                    Text(String(format: String(localized: "stats_orange_wins"),
                                winsOrange))
                    Text(String(format: String(localized: "stats_purple_wins"),
                                winsPurple))
                    Text(String(format: String(localized: "stats_pink_wins"),
                                winsPink))
                }
                .font(.title2)
                .padding(.horizontal)
                
                Spacer()
                
                Button(String(localized: "back_to_menu")) {
                    currentScreen = .menu
                }
                .font(.title2)
                .padding()
            }
        }
    }
}

#Preview {
    ContentView()
}
