import SwiftUI

struct HowToPlayView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("How to Play")
                    .font(.largeTitle)
                    .bold()
                
                Text("1. The game is played on a grid that's 3 squares by 3 squares.")
                Text("2. You are X, your friend (or the computer) is O. Players take turns putting their marks in empty squares.")
                Text("3. The first player to get 3 of her marks in a row (up, down, across, or diagonally) is the winner.")
                Text("4. When all 9 squares are full, the game is over.")
            }
            .padding()
        }
        .navigationTitle("Instructions")
    }
}
