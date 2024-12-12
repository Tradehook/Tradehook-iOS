//
//  PostMediaPlayerCollectionView.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 18/10/24.
//

import UIKit
import AVKit
import AVFoundation

protocol PostMediaPlayerCollectionViewDelegate: AnyObject {
    func tappebleButton()
}

class PostMediaPlayerCollectionView: UICollectionViewCell {

    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var playButton: UIButton!
    @IBOutlet weak var videoPlayerView: UIView!
    @IBOutlet weak var postImagesHoldView: UIView!
    @IBOutlet weak var postImageView: UIImageView!
    @IBOutlet weak var tappebleButton: UIButton!
    
    var player = AVPlayer()
    var delegate: PostMediaPlayerCollectionViewDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.errorLabel.font = UIFont().regular(for: FontSize.size_16)
        self.errorLabel.text = "COMEN_PHOTO_VIDEO_EMPTY_MESSAGE".localized
        self.errorLabel.isHidden = true
    }

    func setupUI(postMedias:[UserMediaInfo] = [UserMediaInfo]() ,indexPath:IndexPath,isPickMedia: Bool = false,pickedMedia: UserPickedMedia = UserPickedMedia()) {
        if isPickMedia {
            DispatchQueue.main.async {
                do {
                    try AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [])
                    try AVAudioSession.sharedInstance().setActive(false)
                } catch {
                    print("Failed to set audio session category: \(error.localizedDescription)")
                }
                self.playButton.isHidden = true
                self.videoPlayerView.isHidden = true
                self.postImagesHoldView.isHidden = false
                if pickedMedia.type == 1 { // Images
                    // Load the image from the URL
                    if let photo = pickedMedia.photo {
                        self.postImageView.image = photo
                    }
                } else { // Videos
                    self.playButton.isHidden = false
                    self.videoPlayerView.isHidden = false
                    self.postImagesHoldView.isHidden = true
                    DispatchQueue.main.async {
                        if let url = pickedMedia.media {
                            if let _ = self.videoPlayerView.layer.sublayers {
                                self.videoPlayerView.layer.sublayers = nil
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
        } else {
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
                    if postMedias[indexPath.item].pickedImage == true {
                        if let imageData = postMedias[indexPath.item].photoData {
                            self.postImageView.image = UIImage(data: imageData)
                        }
                    } else {
                        if let image = postMedias[indexPath.item].path {
                            let placeholder = UIImage(named: "ic_profile")
                            self.postImageView.sd_setImage(with: URL(string: image), placeholderImage: placeholder, options: [], completed: nil)
                        }
                    }
                } else {
                    self.playButton.isHidden = false
                    self.videoPlayerView.isHidden = false
                    self.postImagesHoldView.isHidden = true
                    DispatchQueue.main.async {
                        
                        if let _ = self.videoPlayerView.layer.sublayers {
                            self.videoPlayerView.layer.sublayers = nil
                        }
                        
                        // Set the audio session to playback mode
                        do {
                            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [])
                            try AVAudioSession.sharedInstance().setActive(true)
                        } catch {
                            print("Failed to set audio session category: \(error.localizedDescription)")
                        }
                        
                        if postMedias[indexPath.item].pickedImage == true {
                            if let url = postMedias[indexPath.item].media {
                                self.player = AVPlayer(url:url) // your video url
                            }
                        } else {
                            if let url = URL(string: postMedias[indexPath.item].path ?? "") {
                                self.player = AVPlayer(url: url) // your video url
                            }
                        }
                        // Observe when the video ends
                        NotificationCenter.default.addObserver(
                            self,
                            selector: #selector(self.playerDidFinishPlaying),
                            name: .AVPlayerItemDidPlayToEndTime,
                            object: self.player.currentItem
                        )
                        
                        let playerLayer = AVPlayerLayer(player: self.player)
                        playerLayer.frame = self.videoPlayerView.bounds
                        playerLayer.videoGravity = .resizeAspectFill
                        self.videoPlayerView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
                        self.videoPlayerView.layer.addSublayer(playerLayer)
                        self.player.volume = 1.0
                        self.playButton.isSelected = false
                        self.player.pause()
                    }
                }
            }
        }
    }
    
    @IBAction func tappebleButtonAction(_ sender: Any) {
        delegate?.tappebleButton()
    }
    
    @objc func playerDidFinishPlaying(notification: Notification) {
        // Reset the video to the start and play View
        self.player.seek(to: .zero)
        self.player.pause()
        playButton.isSelected = false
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
