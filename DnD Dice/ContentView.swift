//  Created by RIVERA, ANTOINETTE on 2/2/26.

import SwiftUI

struct ContentView: View {
    @State private var resultMessage = ""
    //@State private var players = ["Anton","Llewelyn","Carla","Carson","Ed","Wendell"]
   @State private var animationTrigger = false
    @State private var isDoneAnimating = true
    enum Dice: Int, CaseIterable {
        case four = 4
        case six = 6
        case eight = 8
        case ten = 10
        case twelve = 12
        case twenty = 20
        case hunderd = 100
        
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
                //.scaleEffect(isDoneAnimating ? 1.0 : 0.6)
                //.opacity(isDoneAnimating ? 1.0 : 0.2)
                .frame(height: 150)
                .onChange(of: animationTrigger) {
                    isDoneAnimating = false
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.4)) {
                        isDoneAnimating = true
                    }
                }
            
            Spacer()
            
            LazyVGrid(columns: [GridItem(.adaptive(minimum:100))]) {
                Group{
                    ForEach(Dice.allCases, id: \.self) { dice in
                        //Text("\(dice.rawValue)")
                        Button("\(dice.rawValue)-sided") {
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
