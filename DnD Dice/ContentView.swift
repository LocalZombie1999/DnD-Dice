//  Created by RIVERA, ANTOINETTE on 2/2/26.

import SwiftUI

struct ContentView: View {
    @State private var resultMessage = ""
    //@State private var players = ["Anton","Llewelyn","Carla","Carson","Ed","Wendell"]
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
                .frame(height: 150)
            
            Spacer()
                        
            Group{
                ForEach(Dice.allCases, id: \.self) { dice in
                    //Text("\(dice.rawValue)")
                    Button("\(dice.rawValue)-sided") {
                        resultMessage = "You rolled a \(dice.roll()) on a \(dice.rawValue)-sided dice"
                    }
                }
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
        }
        .padding()
    }
}
    
    #Preview {
        ContentView()
    }
