import CoreData
import Combine

import SwiftUI
let primaryColor = Color(red: 9/255, green: 33/255, blue: 52/255)
let primaryOrangeColor = Color(red: 201/255, green: 107/255, blue: 70/255)
let primaryPurpleColor = Color(red: 137/255, green: 132/255, blue: 210/255)
let primaryLightBlueColor = Color(red: 19/255, green: 53/255, blue: 80/255)
let psecondaryLightBlueColor = Color(red: 159/255, green: 195/255, blue: 198/255)


//         ChatManager(id: UUID().uuidString, content: "athar answer", date: Date(), sender: .athar)

struct AtharChatView: View {
    
    @State var messageText = ""

    // Messages
    @State var messages: [ChatManager] = [
    ]
    
    @State var cancellable = Set<AnyCancellable>()
    
    let service = AtharService()
    
    var body: some View {
        VStack {
            Text("Ask Athar ...")
                .font(.system(size: 24, weight: .bold))
                .overlay(
                    LinearGradient(
                        colors: [primaryOrangeColor, primaryPurpleColor],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                    .mask(
                        Text("Ask Athar ...")
                            .font(.system(size: 24, weight: .bold))
                    )
                )
            ScrollView{
                LazyVStack{
                    ForEach(messages, id: \.id) { message in
                        messageView(message: message)
                    }
                }
                .padding()
            }
            HStack{
                ZStack(alignment: .leading) {
                    if messageText.isEmpty {
                        Text("Ask Athar ...")
                            .foregroundColor(primaryOrangeColor.opacity(0.6))
                            .padding(.horizontal, 16)
                    }
                    
                    TextField("", text: $messageText)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(12)
                        .foregroundColor(primaryOrangeColor)
                }
                Button {
                    Task {
                        await sendMessage()
                    }
                } label: {
                    Image(systemName: "paperplane.fill")
                        .foregroundColor(.white)
                        .font(.system(size: 20, weight: .bold))
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [primaryOrangeColor, primaryPurpleColor], // Use your custom colors here
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                
            }.padding(.horizontal)
            
        }.background(primaryColor)
    }
    
    func sendMessage() async{
        

        messages.append(ChatManager(id: UUID().uuidString, content: messageText, date: Date(), sender: .me))

       // try? await Task.sleep(nanoseconds: 1_000_000_000)
        
        //messages.append(ChatManager(id: UUID().uuidString, content: "Hello, Athar helps you take better financial dicisions. How can I help?", date: Date(), sender: .athar))

        let messageToSend = messageText
        messageText = ""

        
        let userMessage = ChatManager(id: UUID().uuidString, content: messageText, date: Date(), sender: .me)
        
        
        service.sendMessageToAthar(message: messageToSend) { response in
            if var responseText = response{
                responseText = responseText.replacingOccurrences(of: "\\n", with: "\n").replacingOccurrences(of: "\\t", with: "\t").replacingOccurrences(of: "\\\"", with: "\"").replacingOccurrences(of: "\"", with: "")
                print("Received response:", responseText)
                messages.append(ChatManager(id: UUID().uuidString, content: responseText, date: Date(), sender: .athar))
            } else {
                print("Failed to receive response.")
                messages.append(ChatManager(id: UUID().uuidString, content: "Athar is offline, it will come back soon...", date: Date(), sender: .athar))
            }
        }

    }
    
}
    

func messageView(message: ChatManager) -> some View {
    
    HStack{
        if message.sender == .me {
            Spacer()
           
            VStack(alignment: .leading, spacing: 4) {
                Text(message.content)
                    .foregroundColor(.white)
                    .font(.body) // or .headline, adjust as needed
                
                Text("Me: \(message.date.formatted(date: .abbreviated, time: .shortened))")
                    .foregroundColor(.white.opacity(0.8))
                    .font(.caption) // smaller font
            }
            .padding()
            .background(primaryOrangeColor)
            .cornerRadius(12)
            
            
        }
        //Text(message.content)
          //  .padding()
            //.foregroundColor(message.sender == .me ? .red : .black)
            //.background(message.sender == .me ? .blue : .purple)
            //.cornerRadius(12)
        
        if message.sender == .athar {
            Spacer()
            
            VStack(alignment: .leading, spacing: 4) {
                Text(message.content)
                    .foregroundColor(.white)
                    .font(.body) // or .headline, adjust as needed
                
                Text("Athar: \(message.date.formatted(date: .abbreviated, time: .shortened))")
                    .foregroundColor(.white.opacity(0.8))
                    .font(.caption) // smaller font
            }
            .padding()
            .background(primaryColor)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(
                        LinearGradient(
                            colors: [primaryOrangeColor, primaryPurpleColor],
                            startPoint: .leading,
                            endPoint: .trailing
                        ),
                        lineWidth: 2
                    )
            )

        }
    }
    
}




struct ChatManager{
    let id: String
    let content: String
    let date: Date
    let sender: MessageSender
}

enum MessageSender{
    case me
    case athar
}

#Preview {
    AtharChatView()
}
