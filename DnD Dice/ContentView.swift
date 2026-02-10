//  Created by RIVERA, ANTOINETTE on 2/2/26.

import SwiftUI

struct ContentView: View {
    @State private var resultMessage = ""
    //@State private var players = ["Anton","Llewelyn","Carla","Carson","Ed","Wendell"]
    @State private var animationTrigger = false
    @State private var isDoneAnimating = true
    
    enum Dice: Int, CaseIterable, Identifiable {
            
        case four = 4
        case six = 6
        case eight = 8
        case ten = 10
        case twelve = 12
        case twenty = 20
        case hunderd = 100
        
        var id: Int {
            return rawValue
        }
        var descripition: String {
          return  "\(rawValue)-sided"
        }

        func roll () -> Int {
            return Int.random(in: 1...self.rawValue)
        }
    }
   
    var body: some View {
        
        VStack {
            
            Text("Duegon Dice")
                .font(.largeTitle)
                .fontWeight(.black)
                .foregroundColor(.red)
            
            Spacer()
            
            Text(resultMessage)
                .font(.largeTitle)
                .fontWeight(.medium)
                .multilineTextAlignment(.center)
                .rotation3DEffect(isDoneAnimating ? .degrees(360) : .degrees(0), axis: (x:1, y:0 , z:0))
                .frame(height: 150)
                .onChange(of: animationTrigger) {
                    isDoneAnimating = false
                    withAnimation(.interpolatingSpring(duration: 0.6, bounce: 0.4)) {
                        isDoneAnimating = true
                    }
                }
            
            Spacer()
            
            LazyVGrid(columns: [GridItem(.adaptive(minimum:100))]) {
                Group{
                    ForEach(Dice.allCases) { dice in
                        Button(dice.description) {
                            resultMessage = "You rolled a \(dice.roll()) on a \(dice.rawValue)-sided dice"
                            animationTrigger.toggle()
                        }
                    }
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
            }
        
        }
        .padding()
    }
}
    
    #Preview {
        ContentView()
    }
