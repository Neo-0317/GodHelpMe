//
//  ContentView.swift
//  GodHelpMe
//
//  Created by 任萌 on 2025/10/21.
//

import SwiftUI

struct ContentView: View {
    
    @State var gameType :String = "开心值"
    @State var totalNumber :Int = 10086
    @State var number:Int = 1
    @State var isTap:Bool = false
    
    var body: some View {
        NavigationStack{
            
            ZStack{
                Color(.black).edgesIgnoringSafeArea(.all)
                
                
                VStack {
                    
                    if isTap{
                        
                        Text(gameType + "+" + String(number))
                    }
                    
                    
                    Image("woodfish")
                        .scaleEffect(isTap ? 0.88 :1.0)
                        .onTapGesture {
                            totalNumber += number
                            
                            playAudio(forResource: "1", ofType: "mp3")
                            
                            if !isTap{
                                self.isTap.toggle()
                                DispatchQueue.main.asyncAfter(deadline:
                                        .now()+0.1){
                                            self.isTap.toggle()
                                        }
                            }
                        }
                }
                .padding()
                .navigationTitle(gameType+"："+String(totalNumber))
                .preferredColorScheme(.dark)
            }
            
        }
        
     
    }
}

#Preview {
    ContentView()
}
    
