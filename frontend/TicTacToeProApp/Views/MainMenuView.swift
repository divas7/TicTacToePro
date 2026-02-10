import SwiftUI

struct MainMenuView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 20) {
                    Text("TicTacToePro")
                        .font(.custom("AvenirNext-Bold", size: 40))
                        .foregroundColor(.white)
                        .padding(.bottom, 50)
                    
                    NavigationLink(destination: GameView()) {
                        MenuButton(title: "Play Game", icon: "play.fill")
                    }
                    
                    NavigationLink(destination: SettingsView()) {
                        MenuButton(title: "Settings", icon: "gear")
                    }
                    
                    NavigationLink(destination: HowToPlayView()) {
                        MenuButton(title: "How To Play", icon: "questionmark.circle")
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct MenuButton: View {
    let title: String
    let icon: String // SF Symbol name
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.headline)
            Text(title)
                .font(.headline)
        }
        .frame(width: 280, height: 50)
        .background(Color.blue)
        .foregroundColor(.white)
        .cornerRadius(10)
    }
}
