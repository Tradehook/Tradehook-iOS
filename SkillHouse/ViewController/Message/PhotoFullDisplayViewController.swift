//
//  PhotoFullDisplayViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 11/12/24.
//

import UIKit
import AVFAudio
import AVFoundation

class PhotoFullDisplayViewController: UIViewController {

    @IBOutlet weak var videoView: UIView!
    @IBOutlet weak var holdView: UIView!
    @IBOutlet weak var fullScreenImageView: UIImageView!
    @IBOutlet weak var playButton: UIButton!
    
    var imageURL = ""
    var videoURL = ""
    var player = AVPlayer()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        fullScreenImageView.layer.cornerRadius = 30
        holdView.layer.cornerRadius = 30
        videoView.layer.cornerRadius = 30
        
        if videoURL.isEmpty == false {
            setupVideo()
        } else {
            setupImages()
        }
    }

    func setupImages () {
        self.playButton.isHidden = true
        let placeholder = UIImage(named: "ic_profile")
        self.fullScreenImageView.sd_setImage(with: URL(string: imageURL), placeholderImage: placeholder, options: [], completed: nil)
    }
    
    func setupVideo() {
        DispatchQueue.main.async {
            self.playButton.isHidden = false
            if let _ = self.videoView.layer.sublayers {
                self.videoView.layer.sublayers = nil
            }
            
            // Set the audio session to playback mode
            do {
                try AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [])
                try AVAudioSession.sharedInstance().setActive(true)
            } catch {
                print("Failed to set audio session category: \(error.localizedDescription)")
            }
            
            if let url = URL(string: self.videoURL) {
                self.player = AVPlayer(url:url) // your video url
            }
            
            // Observe when the video ends
            NotificationCenter.default.addObserver(
                self,
                selector: #selector(self.playerDidFinishPlaying),
                name: .AVPlayerItemDidPlayToEndTime,
                object: self.player.currentItem
            )
            
            let playerLayer = AVPlayerLayer(player: self.player)
            playerLayer.frame = self.videoView.bounds
            playerLayer.videoGravity = .resizeAspect
            self.videoView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            self.videoView.layer.addSublayer(playerLayer)
            self.player.volume = 1.0
            self.playButton.isSelected = false
            self.player.pause()
        }
    }
    
    @objc func playerDidFinishPlaying(notification: Notification) {
        // Reset the video to the start and play View
        self.player.seek(to: .zero)
        self.player.pause()
        playButton.isSelected = false
    }
    
    @IBAction func backButton(_ sender: Any) {
        dismissView()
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
