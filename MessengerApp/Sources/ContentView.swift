import SwiftUI
import DesignSystem

public struct ContentView: View {
    public init() {}

    public var body: some View {
            VStack {
                Avatar(size: 80)
                IconTokens.sort
                    .resizable()
                    .frame(width: 60
                           ,height: 60)
                    .foregroundStyle(ColorTokens.Success.dark)
                    .backgroundStyle(Color.black)

                Text("H1 MessengerApp")
                    .font(FontTokens.Heading.h1)
                Text("H2 MessengerApp")
                    .font(FontTokens.Heading.h2)
                Text("H3 MessengerApp")
                    .font(FontTokens.Heading.h3)
                Text("H3 MessengerApp")
                    .font(FontTokens.Heading.h4)
                Text("H3 MessengerApp")
                    .font(FontTokens.Heading.h5)


                
                TestButton(title: "Начать") {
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
