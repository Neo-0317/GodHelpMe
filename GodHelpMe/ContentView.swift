//
//  ContentView.swift
//  GodHelpMe
//
//  Created by 任萌 on 2025/10/21.
//

import SwiftUI

struct ContentView: View {
    
    @State var gameType :String = "开心值"
    @State var totalNumber :Int = 0
    @State var number:Int = 1
    @State var isTap:Bool = false
    @State var currentSentence = "";
    
    let sentences = [
            "中头彩",
            "在北京上海各有5套房",
            "一夜暴富",
            "出门被钱砸",
            "彩票号码全中",
            "奖金拿到手软",
            "继承亿万家产",
            "补偿款塞满账户",
            "摇中顶奢豪宅",
            "解锁亿万信托",
            "名下油田投产",
            "被神秘富豪认亲",
            "出门捡到大额存单",
            "祖传老宅挖出稀世珍宝",
            "抽中一生无忧卡"
    ]
    
    var body: some View {
        
        
        
        NavigationStack{
            
            ZStack{
                Color(.black).edgesIgnoringSafeArea(.all)
                
                
                VStack {
                    if isTap{
                        
                        Text(currentSentence).font(.custom("MarkerFelt-Wide", size: 38))
                        
                        Text(gameType + "+" + String(number)).font(.custom("MarkerFelt-Wide", size: 38))
                    }
                    
                    
                    Image("woodfish")
                        .scaleEffect(isTap ? 0.88 :1.0)
                        .onTapGesture {
                            totalNumber += number
                            
                            currentSentence = getRandomSentence()
                            
                            playAudio(forResource: "1", ofType: "mp3")
                            
                            if !isTap{
                                self.isTap.toggle()
                                DispatchQueue.main.asyncAfter(deadline:
                                        .now()+0.4){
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
    
    private func getRandomSentence() -> String{
        
        let randomIndex = Int.random(in: 0 ..< sentences.count)
        
        return sentences[randomIndex]
        
        
    }
    
    
}

#Preview {
    ContentView()
}
    
