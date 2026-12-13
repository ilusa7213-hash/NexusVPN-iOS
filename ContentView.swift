import SwiftUI

struct ContentView: View {
    @State private var isConnected = false
    @State private var selectedServer = "🇫🇮 Cloud9 (Финляндия)"
    @State private var servers = ["🇫🇮 Cloud9 (Финляндия)", "🇸🇪 Швеция 1", "🇸🇪 Швеция 2"]
    
    var body: some View {
        VStack {
            HStack {
                Button(action: {}) { Image(systemName: "gearshape").font(.title) }.foregroundColor(.gray)
                Spacer()
                Button(action: {}) { Image(systemName: "plus").font(.title) }.foregroundColor(.gray)
            }.padding()
            
            Spacer()
            
            Button(action: { isConnected.toggle() }) {
                ZStack {
                    Circle()
                        .fill(isConnected ? Color.green : Color.white)
                        .frame(width: 160, height: 160)
                        .shadow(color: .gray.opacity(0.3), radius: 10, x: 0, y: 5)
                    Image(systemName: "power")
                        .font(.system(size: 60))
                        .foregroundColor(isConnected ? .white : .gray)
                }
            }
            
            Text(isConnected ? "ПОДКЛЮЧЕНО" : "ОТКЛЮЧЕНО")
                .font(.headline)
                .foregroundColor(isConnected ? .green : .gray)
                .padding(.top, 20)
            
            Spacer()
            
            Picker("Сервер", selection: $selectedServer) {
                ForEach(servers, id: \.self) { server in Text(server) }
            }
            .pickerStyle(MenuPickerStyle())
            .padding()
            .background(Color.white)
            .cornerRadius(10)
            .padding(.horizontal)
            
            Spacer()
        }
        .background(Color(red: 0.95, green: 0.95, blue: 0.97).edgesIgnoringSafeArea(.all))
    }
}