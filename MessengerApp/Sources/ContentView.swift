import SwiftUI
import DesignSystem

public struct ContentView: View {
    public init() {}

    public var body: some View {
            VStack {
                Text("MessengerApp")
                
                TestButton(title: "Начать") {
                    print("Нажал кнопку")
                }
                .padding()
            }
        }
    }



struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
