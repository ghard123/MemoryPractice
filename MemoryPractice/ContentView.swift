import SwiftUI
import AVFAudio

struct ContentView: View {
    @State private var totalGuesses = 0
    @State private var gameMessage = ""
    @State private var tileBack = "⚪️"
    @State private var tiles = ["🌶️", "🚀", "🚙", "🐶", "🕷️", "🐸", "🐞", "🦋", "🚒", "🥎", "🐳", "☘️"]
    @State private var emojiShowing = Array(repeating: false, count: 24)
    @State private var guesses: [Int] = []
    @State private var disableButtons = false
    @State private var audioPlayer: AVAudioPlayer!
    
    var body: some View {
        VStack {
            Text("Total guesses: \(totalGuesses)")
                .font(.largeTitle)
                .fontWeight(.black)
            Spacer()
            VStack {
                HStack {
                    Button(emojiShowing[0] == false ? tileBack : tiles[0]) {
                        let index = 0
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[1] == false ? tileBack : tiles[1]) {
                        let index = 1
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[2] == false ? tileBack : tiles[2]) {
                        let index = 2
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[3] == false ? tileBack : tiles[3]) {
                        let index = 3
                        buttonTapped(index: index)
                    }
                }
                HStack {
                    Button(emojiShowing[4] == false ? tileBack : tiles[4]) {
                        let index = 4
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[5] == false ? tileBack : tiles[5]) {
                        let index = 5
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[6] == false ? tileBack : tiles[6]) {
                        let index = 6
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[7] == false ? tileBack : tiles[7]) {
                        let index = 7
                        buttonTapped(index: index)
                    }
                }
                HStack {
                    Button(emojiShowing[8] == false ? tileBack : tiles[8]) {
                        let index = 8
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[9] == false ? tileBack : tiles[9]) {
                        let index = 9
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[10] == false ? tileBack : tiles[10]) {
                        let index = 10
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[11] == false ? tileBack : tiles[11]) {
                        let index = 11
                        buttonTapped(index: index)
                    }
                }
                HStack {
                    Button(emojiShowing[12] == false ? tileBack : tiles[12]) {
                        let index = 12
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[13] == false ? tileBack : tiles[13]) {
                        let index = 13
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[14] == false ? tileBack : tiles[14]) {
                        let index = 14
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[15] == false ? tileBack : tiles[15]) {
                        let index = 15
                        buttonTapped(index: index)
                    }
                }
                HStack {
                    Button(emojiShowing[16] == false ? tileBack : tiles[16]) {
                        let index = 16
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[17] == false ? tileBack : tiles[17]) {
                        let index = 17
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[18] == false ? tileBack : tiles[18]) {
                        let index = 18
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[19] == false ? tileBack : tiles[19]) {
                        let index = 19
                        buttonTapped(index: index)
                    }
                }
                HStack {
                    Button(emojiShowing[20] == false ? tileBack : tiles[20]) {
                        let index = 20
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[21] == false ? tileBack : tiles[21]) {
                        let index = 21
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[22] == false ? tileBack : tiles[22]) {
                        let index = 22
                        buttonTapped(index: index)
                    }
                    Button(emojiShowing[23] == false ? tileBack : tiles[23]) {
                        let index = 23
                        buttonTapped(index: index)
                    }
                }
            }
            .font(.largeTitle)
            .buttonStyle(.borderedProminent)
            .tint(.white)
            .controlSize(.large)
            .disabled(disableButtons)
            Text(gameMessage)
                .font(.largeTitle)
                .frame(height: 80)
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.5)
            Spacer()
            if guesses.count == 2 {
                if emojiShowing.contains(false) {
                    Button("Another Try?") {
                        disableButtons = false
                        if tiles[guesses[0]] != tiles[guesses[1]] {
                            emojiShowing[guesses[0]] = false
                            emojiShowing[guesses[1]] = false
                        }
                        guesses.removeAll()
                        gameMessage = ""
                    }
                    .buttonStyle(.borderedProminent)
                    .font(.title)
                    .tint(tiles[guesses[0]] == tiles[guesses[1]] ? .mint : .red)
                    .frame(height: 80)
                } else {
                    Button("Play Again?") {
                        disableButtons = false
                        guesses.removeAll()
                        gameMessage = ""
                        emojiShowing = Array(repeating: false, count: 24)
                        totalGuesses = 0
                        tiles.shuffle()
                    }
                    .buttonStyle(.borderedProminent)
                    .font(.title)
                    .tint(.orange)
                    .frame(height: 80)
                }
            } else {
                Rectangle()
                    .fill(.clear)
                    .frame(height: 80)
            }
        }
        .padding()
        .onAppear {
            tiles = tiles + tiles
            tiles.shuffle()
        }
    }
    func buttonTapped(index: Int) {
//        Task {
            playSound(soundName: "tile-flip")
//        }
        if emojiShowing[index] == false {
            emojiShowing[index] = true
            totalGuesses += 1
            guesses.append(index)
            if guesses.count == 2 {
                disableButtons = true
                checkForMatch()
            }
        }
    }
    func checkForMatch() {
        if emojiShowing.contains(false) {
            if tiles[guesses[0]] == tiles[guesses[1]] {
//                Task {
                    playSound(soundName: "correct")
//                }
                gameMessage = "✅ You found a match"
            } else {
//                Task {
                    playSound(soundName: "wrong")
//                }
                gameMessage = "❌ Not a match"
            }
        } else {
//            Task {
                playSound(soundName: "ta-da")
//            }
            gameMessage = "You have guessed them all"
        }
    }
    func playSound(soundName: String) {
        if audioPlayer != nil && audioPlayer.isPlaying {
            audioPlayer.stop()
        }
        guard let soundFile = NSDataAsset(name: soundName) else {
            print("Could not read the file \(soundName)")
            return
        }
        do {
            let player = try AVAudioPlayer(data: soundFile.data)
            audioPlayer = player
            Task {
                do {
                    _ = try await AVAudioSession.sharedInstance().activate()
                    player.play()
                } catch {
                    print("ERROR: \(error.localizedDescription) activating audio session")
                }
            }
        } catch {
            print("ERROR: \(error.localizedDescription) creating audioPlayer")
        }
    }
}

#Preview {
    ContentView()
}


//    func playSound(soundName: String) {
//        if audioPlayer != nil && audioPlayer.isPlaying {
//            audioPlayer.stop()
//        }
//        guard let soundFile = NSDataAsset(name: soundName) else {
//            print("No sound file located")
//            return
//        }
//        do {
//            audioPlayer = try AVAudioPlayer(data: soundFile.data)
//            audioPlayer.play()
//        } catch {
//            print("ERROR")
//        }
//    }


//@State private var tiles = ["🌶️", "🚀", "🚙", "🐶", "🕷️", "🐸", "🐞", "🦋"]
