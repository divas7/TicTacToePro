import SwiftUI

struct GameView: View {
    @StateObject private var viewModel = GameViewModel()
    
    var body: some View {
        GeometryReader { geometry in
            VStack {
                Spacer()
                
                // Score Board
                HStack {
                    VStack {
                        Text("Player X")
                            .font(.headline)
                        Text("\(viewModel.scores["Player X"] ?? 0)")
                            .font(.largeTitle)
                    }
                    .padding()
                    
                    VStack {
                        Text("Player O")
                            .font(.headline)
                        Text("\(viewModel.scores["Player O"] ?? 0)")
                            .font(.largeTitle)
                    }
                    .padding()
                }
                .foregroundColor(.white)
                
                // Game Board
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]) {
                    ForEach(0..<9) { i in
                        ZStack {
                            Circle()
                                .foregroundColor(.red.opacity(0.5)) // Placeholder Style
                                .frame(width: geometry.size.width / 3 - 15,
                                       height: geometry.size.width / 3 - 15)
                            
                            Image(systemName: viewModel.game.moves[i]?.indicator ?? "")
                                .resizable()
                                .frame(width: 40, height: 40)
                                .foregroundColor(.white)
                        }
                        .onTapGesture {
                            viewModel.processPlayerMove(for: i)
                        }
                    }
                }
                .padding()
                
                Spacer()
                
                Text(viewModel.game.activePlayer == .x ? "Player X's Turn" : "Player O's Turn")
                    .font(.title2)
                    .foregroundColor(.white)
                
                Spacer()
            }
            .background(Color.black.edgesIgnoringSafeArea(.all)) // Dark Mode by default for now
            .alert(item: $viewModel.alertItem) { alertItem in
                Alert(title: alertItem.title,
                      message: alertItem.message,
                      dismissButton: .default(alertItem.buttonTitle, action: {
                        viewModel.resetGame()
                      }))
            }
        }
    }
}
