//
//  ContentView.swift
//  HiyaApp
//
//  Created by OM BHAGWAN on 22/11/25.
//

import SwiftUI
import FoundationModels

struct ContentView: View {
    
   private let largeLanguageModel = SystemLanguageModel.default
   private let session = LanguageModelSession()
    
    
    @State private var response:String = ""
    @State private var isLoading:Bool = false
    
    var body: some View {
        VStack {
            
            Spacer()
            switch largeLanguageModel.availability {
            case .available:
                if response.isEmpty {
                    if isLoading {
                        ProgressView()
                    }
                    else {
                        Text("Tap the button to get fun response")
                            .foregroundStyle(.tertiary)
                            .multilineTextAlignment(.center)
                            .font(.title)
                    }
                   
                }
                else {
                    Text(response)
                }
               
            case .unavailable(.deviceNotEligible):
                Text("Your device isn't eligable for apple intelligence.")
            case .unavailable(.appleIntelligenceNotEnabled):
                Text("Please enable apple intelligence in your settings.")
            case .unavailable(.modelNotReady):
                Text("The AI model is not ready.")
            case .unavailable(_):
                Text("The AI feature unavailable.")
            }
            
            Spacer()
            
            Button {
                Task {
                    isLoading = true
                    defer { isLoading = false }
                    let prompt = "what is swift ui. tell me in detail"
                    
                    do {
                        let response = try await session.respond(to: prompt)
                        self.response = response.content
                    }
                    catch {
                        response = "Failed to get response :\(error.localizedDescription)"
                    }
                    
                }
                
               
            } label: {
                Text("Welcome")
                    .font(Font.largeTitle)
                    .padding()
            }
            .buttonStyle(.borderedProminent)
            .buttonSizing(.flexible)
        }
        .padding()
        .tint(.purple)
    }
}

#Preview {
    ContentView()
}
