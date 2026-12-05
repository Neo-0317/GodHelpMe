//
//  AudioPlayer.swift
//  GodHelpMe
//
//  Created by 任萌 on 2025/11/19.
//

import AVFoundation
import Foundation

var soundPlayer: AVAudioPlayer?

func playAudio(forResource: String, ofType: String) {
    guard let path = Bundle.main.path(forResource: forResource, ofType: ofType) else {
        print("音频文件未找到: \(forResource).\(ofType)")
        return
    }
    let url = URL(fileURLWithPath: path)
    do {
        soundPlayer = try AVAudioPlayer(contentsOf: url)
        soundPlayer?.play()
    } catch {
        print("音频文件出现问题: \(error.localizedDescription)")
    }
}
