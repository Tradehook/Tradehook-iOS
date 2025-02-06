//
//  GridVideoCollectionViewCell.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 23/10/24.
//

import UIKit
import AVFAudio
import AVFoundation

class GridVideoCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var videoView: UIView!
    @IBOutlet weak var playButton: UIButton!
    @IBOutlet weak var chooseProfileImage: UIButton!

    var player = AVPlayer()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        videoView.layer.cornerRadius = 20
        self.contentView.layer.cornerRadius = 20
    }
    
    func setupVideoView(videoURL: String) {
        DispatchQueue.main.async {
            if let url = URL(string: videoURL) {
                if let sublayers = self.videoView.layer.sublayers {
                    self.videoView.layer.sublayers = nil
                }
                
                // Set the audio session to playback mode
                do {
                    try AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [])
                    try AVAudioSession.sharedInstance().setActive(true)
                } catch {
                    print("Failed to set audio session category: \(error.localizedDescription)")
                }
                // Observe when the video ends
                NotificationCenter.default.addObserver(
                    self,
                    selector: #selector(self.playerDidFinishPlaying),
                    name: .AVPlayerItemDidPlayToEndTime,
                    object: self.player.currentItem
                )
                
                self.player = AVPlayer(url: url) // your video url
                let playerLayer = AVPlayerLayer(player: self.player)
                playerLayer.frame = self.videoView.bounds
                playerLayer.videoGravity = .resizeAspectFill
                self.videoView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
                self.videoView.layer.addSublayer(playerLayer)
                self.player.volume = 1.0
                self.player.pause()
                self.playButton.isSelected = false
            }
        }
    }
    
    @objc func playerDidFinishPlaying(notification: Notification) {
        // Reset the video to the start and play View
        self.player.seek(to: .zero)
        self.player.pause()
        playButton.isSelected = false
    }
    
    @IBAction func playButtonAction(_ sender: UIButton) {
        if playButton.isSelected {
            self.player.pause()
            playButton.isSelected = false
        } else {
            self.player.play()
            playButton.isSelected = true
        }
        
    }
}
