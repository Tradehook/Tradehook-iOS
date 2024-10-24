//
//  PostMediaPlayerCollectionView.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 18/10/24.
//

import UIKit
import AVKit
import AVFoundation

class PostMediaPlayerCollectionView: UICollectionViewCell {

    @IBOutlet weak var playButton: UIButton!
    @IBOutlet weak var videoPlayerView: UIView!
    @IBOutlet weak var postImagesHoldView: UIView!
    @IBOutlet weak var postImageView: UIImageView!
    
    var player = AVPlayer()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    func setupUI(postMedias:[UserMediaInfo],indexPath:IndexPath) {
        DispatchQueue.main.async {
            // Set the audio session to playback mode
            do {
                try AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [])
                try AVAudioSession.sharedInstance().setActive(false)
            } catch {
                print("Failed to set audio session category: \(error.localizedDescription)")
            }
            if postMedias[indexPath.item].type == 1 { // 1 = Images or 2 = Video
                self.playButton.isHidden = true
                self.videoPlayerView.isHidden = true
                self.postImagesHoldView.isHidden = false
                if let image = postMedias[indexPath.item].path {
                    let placeholder = UIImage(named: "ic_profile")
                    self.postImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
                }
            } else {
                self.playButton.isHidden = false
                self.videoPlayerView.isHidden = false
                self.postImagesHoldView.isHidden = true
                DispatchQueue.main.async {
                    if let url = URL(string: postMedias[indexPath.item].path ?? "") {
                        if let sublayers = self.videoPlayerView.layer.sublayers {
                            self.videoPlayerView.layer.sublayers = nil
                        }
                        
                        // Set the audio session to playback mode
                        do {
                            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [])
                            try AVAudioSession.sharedInstance().setActive(true)
                        } catch {
                            print("Failed to set audio session category: \(error.localizedDescription)")
                        }
                        
                        self.player = AVPlayer(url: url) // your video url
                        let playerLayer = AVPlayerLayer(player: self.player)
                        playerLayer.frame = self.videoPlayerView.bounds
                        playerLayer.videoGravity = .resizeAspectFill
                        self.videoPlayerView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
                        self.videoPlayerView.layer.addSublayer(playerLayer)
                        self.player.volume = 1.0
                        self.player.pause()
                    }
                }
            }
        }
    }
    
    @IBAction func playButtonAction(_ sender: Any) {
        if playButton.isSelected {
            self.player.pause()
            playButton.isSelected = false
        } else {
            self.player.play()
            playButton.isSelected = true
        }
    }
}
