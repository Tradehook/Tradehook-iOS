//
//  AddPostViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 27/09/24.
//

import UIKit
import iOSDropDown
import PhotosUI
import AVFoundation

class AddPostViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var deleteButton: UIButton!
    @IBOutlet weak var pageController: UIPageControl!
    @IBOutlet weak var postMediaCollectionView: UICollectionView!
    @IBOutlet weak var tagCollectionHoldView: UIView!
    @IBOutlet weak var collectionViewHeightConst: NSLayoutConstraint!
    @IBOutlet weak var tagUserDisplayCollectionView: UICollectionView!
    
    @IBOutlet weak var tagAddButton: UIButton!
    @IBOutlet weak var addPhotoButton: UIButton!
    @IBOutlet weak var saveButton: UIButton!
    @IBOutlet weak var postTitleHoldView: UIView!
    @IBOutlet weak var postTitleTF: UITextField!
    @IBOutlet weak var postTitleLabel: UILabel!
    
//    @IBOutlet weak var tagAgencyTF: UITextField!
    @IBOutlet weak var tagAgencyHoldView: UIView!
    @IBOutlet weak var tagAgencyLabel: UILabel!
    
    @IBOutlet weak var skillTF: DropDown!
    @IBOutlet weak var skillHoldView: UIView!
    @IBOutlet weak var skillLabel: UILabel!
    
    @IBOutlet weak var locationTF: UITextField!
    @IBOutlet weak var locationHoldView: UIView!
    @IBOutlet weak var locationLabel: UILabel!
    
    @IBOutlet weak var postDescriptionTF: UITextView!
    @IBOutlet weak var postDescriptionHoldView: UIView!
    @IBOutlet weak var postDescriptionLabel: UILabel!
    @IBOutlet weak var addPhotoHoldView: UIView!
    
    var postViewModule = PostViewModule()
    var userViewModule = LoginViewModule()
    var imagesData = [Data]()
    var displayImages = [UIImage]()
    var videoData = [Data]()
    var skillId = 0
    var selectedUser = [UsersListInfo]()
    var isEditPost = false
    
    override func viewDidLoad() {
        super.viewDidLoad()

        DispatchQueue.main.async {
            self.setupUI()
        }
    }
    
    func setupUI () {
        addPhotoHoldView.layer.cornerRadius = 30
        
        saveButton.setTitle("COMEN_SAVE".localized, for: .normal)
        saveButton.titleLabel?.font = UIFont().Bold(for: FontSize.size_12)
        saveButton.layer.cornerRadius = saveButton.frame.size.height / 2
        
        postTitleLabel.text = "POST_TITLE".localized
        postTitleTF.placeholder = "POST_TITLE_PLACEHOLDER".localized
        postTitleLabel.font = UIFont().regular(for: FontSize.size_16)
        postTitleHoldView.layer.cornerRadius = postTitleHoldView.frame.size.height / 2
        
        tagAgencyLabel.text = "TAG_ENDORESMENT".localized
        tagAddButton.setTitle("TAG_ENDORESMENT_PLACEHOLDER".localized, for: .normal)
        tagAddButton.titleLabel?.font = UIFont().regular(for: FontSize.size_16)
        tagAgencyLabel.font = UIFont().regular(for: FontSize.size_16)
        tagAgencyHoldView.layer.cornerRadius = tagAgencyHoldView.frame.size.height / 2
        
        skillLabel.text = "SKILL".localized
        skillTF.placeholder = "SKILL_PLACEHOLDER".localized
        skillLabel.font = UIFont().regular(for: FontSize.size_16)
        skillHoldView.layer.cornerRadius = skillHoldView.frame.size.height / 2
        
        locationLabel.text = "LOCATION".localized
        locationTF.placeholder = "LOCATION_PLACEHOLDER".localized
        locationLabel.font = UIFont().regular(for: FontSize.size_16)
        locationHoldView.layer.cornerRadius = locationHoldView.frame.size.height / 2
        
        postDescriptionLabel.text = "POST_DESCRIPTION".localized
//        postDescriptionTF.text = "POST_DESCRIPTION_PLACEHOLDER".localized
        postDescriptionLabel.font = UIFont().regular(for: FontSize.size_16)
        postDescriptionHoldView.layer.cornerRadius = 20
        
        addPhotoButton.layer.cornerRadius = 20
        addPhotoButton.borderWidth = 1
        addPhotoButton.layer.borderColor = UIColor.borderColor?.cgColor
        
        deleteButton.layer.cornerRadius = 20
        deleteButton.borderWidth = 1
        deleteButton.layer.borderColor = UIColor.borderColor?.cgColor
        
        MediaPickerHelper.shared.delegate = self
        
        fatchSetting()
        
        // Create the collection view layout
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10
        
        // Initialize collection view
        tagUserDisplayCollectionView.collectionViewLayout = layout
        tagUserDisplayCollectionView.delegate = self
        tagUserDisplayCollectionView.dataSource = self
        tagUserDisplayCollectionView.register(cellId: .SkillCategoryCollectionView)
        
        tagCollectionHoldView.layer.cornerRadius = 20
        
        self.postMediaCollectionView.delegate = self
        self.postMediaCollectionView.dataSource = self
        self.postMediaCollectionView.register(cellId: .postMediaPlayerCollectionView)
        self.postMediaCollectionView.layer.cornerRadius = 30
        self.postMediaCollectionView.layer.borderColor = UIColor.borderColor?.cgColor
        self.postMediaCollectionView.layer.borderWidth = 1
        
        pageController.currentPage = 0              // Start at the first page
        pageController.hidesForSinglePage = true
        pageController.numberOfPages = displayImages.count
        self.isEditPost = false
    }
    
    func freshPostDetailsSetup() {
        self.postTitleTF.text = ""
        self.postDescriptionTF.text = ""
        self.imagesData.removeAll()
        self.videoData.removeAll()
        self.locationTF.text = ""
        self.skillTF.text = ""
        self.selectedUser.removeAll()
        self.collectionViewHeightConst.constant = 0
        self.tagCollectionHoldView.isHidden = true
        self.tagUserDisplayCollectionView.isHidden = true
        self.isEditPost = false
        pageController.currentPage = 0              // Start at the first page
        pageController.hidesForSinglePage = true
        pageController.numberOfPages = displayImages.count
        self.tagUserDisplayCollectionView.reloadData()
        self.postMediaCollectionView.reloadData()
        saveButton.setTitle("COMEN_SAVE".localized, for: .normal)
        self.deleteButton.isHidden = true
    }
    
    func setupEditPostDetails(homeFeed:HomeFeedDetailsModel) {
        if let postId = homeFeed.post?.id {
            self.saveButton.setTitle("COMEN_EDIT".localized, for: .normal)
            getPostDetails(postId: postId)
        }
    }
    
    // Fatch Setting API
    func fatchSetting(){
//        showLoder()
        userLoginModule.fatchSetting { data, status, mes in
//            hideLoader()
            if data?.status ?? false {
                
                let skillsValue = data?.data?.skills?.map { $0.name }
                let skillsIds = data?.data?.skills?.map { $0.id }
                
                self.skillTF.placeholder = "COMEN_ENTER_SKILL".localized
                if let value = skillsValue {
                    self.skillTF.optionArray = value.compactMap { $0 } // The options to display
                }
                self.skillTF.rowBackgroundColor = .white
                self.skillTF.selectedRowColor = .lightGray
                self.skillTF.arrowSize = 12 // Optional: Change the size of the arrow
                self.skillTF.rowHeight = 40
                self.skillTF.delegate = self
                // Handle selection
                self.skillTF.didSelect { selectedText, index, id in
                    if let skillId = skillsIds?[index] {
                        self.skillId = skillId
                        print("Experience ID: \(skillId)")
                    }
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        if skillTF == textField{
            // Return false to prevent the text field from becoming the first responder
            return false
        } else {
            return true
        }
    }
    
    // Add New Post
    func addNewPost(imageData:[Data],title:String,content:String,location:String,skill_id:Int,status:Int,users:String,videoData:[Data]){
        showLoder()
        let param = ["title":title,"content":content,"location":location,"skill_id":skill_id,"status":status,"users":users] as [String : Any]
        print(param)
        postViewModule.addNewPost(params: param, imageData: imageData, videoData: videoData) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.freshPostDetailsSetup()
                self.showAlert(title: "COMEN_SUCCESS".localized, message: "COMEN_POST_ADDED_SUCCESS".localized )
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Update Post
    func updatePost(imageData:[Data],title:String,content:String,location:String,skill_id:Int,status:Int,users:String,videoData:[Data],postId:Int){
        showLoder()
        let param = ["title":title,"content":content,"location":location,"skill_id":skill_id,"status":status,"users":users] as [String : Any]
        postViewModule.updatePost(params: param, imageData: imageData, videoData: videoData, postId: postId) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: "COMEN_POST_ADDED_SUCCESS".localized )
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Remove Media
    func removeMediaInPost(mediaId: Int){
        showLoder()
        postViewModule.removePostInMedia(mediaId: mediaId) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                self.showAlert(title: "COMEN_SUCCESS".localized, message: "COMEN_POST_ADDED_SUCCESS".localized )
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Update Post
    func getPostDetails(postId:Int){
        showLoder()
        postViewModule.getPostDetails(postId: postId) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                if let homeFeed = data?.data {
                    self.postTitleTF.text = homeFeed.title
                    self.postDescriptionTF.text = homeFeed.content
                    self.locationTF.text = homeFeed.location
                    self.skillTF.text = homeFeed.skill_id?.name
                    self.skillId = homeFeed.skill_id?.id ?? 0
                    self.isEditPost = true
                    self.postMediaCollectionView.reloadData()
                    self.pageController.currentPage = 0              // Start at the first page
                    self.pageController.hidesForSinglePage = true
                    self.pageController.numberOfPages = homeFeed.galleries?.count ?? 0
                    if let userList = homeFeed.users {
                        self.selectedUser = userList
                        self.tagUserDisplayCollectionView.reloadData()
                        self.collectionViewHeightConst.constant = 200
                        self.tagUserDisplayCollectionView.isHidden = false
                        self.tagCollectionHoldView.isHidden = false
                    } else {
                        self.collectionViewHeightConst.constant = 0
                        self.tagUserDisplayCollectionView.isHidden = true
                        self.tagCollectionHoldView.isHidden = true
                    }
                    
                    if let galleries = homeFeed.galleries {
//                        for gallery in galleries {
//                            if gallery.type == 1 {
//                                // Images URL to Convert Data
//                                self.urlToConvertData(from: gallery.path ?? "") { data in
//                                    if let imageData = data {
//                                        self.imagesData.append(imageData)
//                                    }
//                                }
//                            } else {
//                                // Video URL to Convert Data
//                                self.downloadMP4Data(from: gallery.path ?? "") { data in
//                                    if let videoData = data {
//                                        self.videoData.append(videoData)
//                                    }
//                                }
//                            }
//                        }
                        self.deleteButton.isHidden = false
                    }
                }
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
//    func urlToConvertData(from urlString: String, completion: @escaping (Data?) -> Void) {
//        // Convert the string into a URL object
//        guard let url = URL(string: urlString) else {
//            print("Invalid URL string.")
//            completion(nil)
//            return
//        }
//        
//        // Start the download task
//        let task = URLSession.shared.dataTask(with: url) { data, response, error in
//            // Check for errors
//            if let error = error {
//                print("Error downloading data: \(error.localizedDescription)")
//                completion(nil)  // Pass nil to completion handler in case of an error
//                return
//            }
//            
//            // Pass the downloaded data to the completion handler
//            completion(data)
//        }
//        task.resume()  // Start the download task
//    }
//    
//    // Function to download MP4 data from the given URL string
//    func downloadMP4Data(from urlString: String, completion: @escaping (Data?) -> Void) {
//        // Convert the string into a URL object
//        guard let url = URL(string: urlString) else {
//            print("Invalid URL string.")
//            completion(nil)
//            return
//        }
//
//        // Start the download task
//        let task = URLSession.shared.dataTask(with: url) { data, response, error in
//            // Check for errors
//            if let error = error {
//                print("Error downloading data: \(error.localizedDescription)")
//                completion(nil)
//                return
//            }
//
//            // Ensure the response is an HTTP response
//            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 {
//                // Pass the downloaded data to the completion handler
//                completion(data)
//            } else {
//                print("Failed to download file: Invalid response or status code")
//                completion(nil)
//            }
//        }
//        task.resume()  // Start the download task
//    }

    @IBAction func tagUserButtonAction(_ sender: Any) {
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .TagUserViewController) as? TagUserViewController else {
            return
        }
        vc.delegate = self
        vc.selectedUser = self.selectedUser
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func deleteButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func addPhotoButtonAction(_ sender: Any) {
//
        if #available(iOS 14.0, *) {
            var configuration = PHPickerConfiguration()
            configuration.selectionLimit = 0 // 0 means no limit on selection (infinite)
            configuration.filter = .any(of: [.images, .videos]) // Allow both photos and videos
            
            let picker = PHPickerViewController(configuration: configuration)
            picker.delegate = self
            self.present(picker, animated: true, completion: nil)
        } else {
//            MediaPickerHelper.shared.presentCamera(on: self,isBothSelecred: true)
        }
        
    }
    
    @IBAction func saveButtonAction(_ sender: Any) {
        if postTitleTF.text?.isEmpty == true {
            showAlert(title:  "COMEN_ALERT".localized, message: "POST_TITLE_VALIDATION".localized)
            return
        }
        
        if postDescriptionTF.text?.isEmpty == true {
            showAlert(title:  "COMEN_ALERT".localized, message: "POST_DESCRIOTION_VALIDATION".localized)
            return
        }
        
        if locationTF.text?.isEmpty == true {
            showAlert(title:  "COMEN_ALERT".localized, message: "POST_LOCATION_VALIDATION".localized)
            return
        }
        
        if skillTF.text?.isEmpty == true {
            showAlert(title:  "COMEN_ALERT".localized, message: "POST_SKILL_VALIDATION".localized)
            return
        }
        
        if selectedUser.isEmpty {
            showAlert(title:  "COMEN_ALERT".localized, message: "POST_AGENCY_VALIDATION".localized)
            return
        }
        
//        if imagesData.isEmpty {
//            showAlert(title:  "COMEN_ALERT".localized, message: "POST_DOCUMENT_VALIDATION".localized)
//            return
//        }
//        
//        if videoData.isEmpty {
//            showAlert(title:  "COMEN_ALERT".localized, message: "POST_DOCUMENT_VALIDATION".localized)
//            return
//        }
        
        let tagUserId = selectedUser.map { $0.id }
        let tagsUserString = tagUserId.compactMap { $0 }.map { String($0) }.joined(separator: ",")
        if !isEditPost {
            addNewPost(imageData: self.imagesData, title: self.postTitleTF.text ?? "", content: postDescriptionTF.text ?? "", location: locationTF.text ?? "", skill_id: skillId, status: 1, users: tagsUserString, videoData: self.videoData)
        } else {
            updatePost(imageData: self.imagesData, title: self.postTitleTF.text ?? "", content: postDescriptionTF.text ?? "", location: locationTF.text ?? "", skill_id: skillId, status: 1, users: tagsUserString, videoData: self.videoData, postId: postViewModule.postDetail.data?.id ?? 0)
        }
    }
}

extension AddPostViewController: MediaPickerDelegate {
    func selectedImages(_ images: UIImage) {
        if let imageData = images.jpegData(compressionQuality: 0.5) {
            imagesData.append(imageData)
        }
    }
    
    func selectedFile(_ file: URL) {
        do {
            let data = try Data(contentsOf: file)
            imagesData.append(data)
        } catch {
            print("Error loading data: \(error)")
        }
    }
}

extension AddPostViewController: TagUserViewControllerDelegate {
    func didSelectUser(_ user: [UsersListInfo]) {
        if !user.isEmpty {
            selectedUser = user
            tagUserDisplayCollectionView.reloadData()
            collectionViewHeightConst.constant = 200
            tagUserDisplayCollectionView.isHidden = false
            tagCollectionHoldView.isHidden = false
        } else {
            collectionViewHeightConst.constant = 0
            tagUserDisplayCollectionView.isHidden = true
            tagCollectionHoldView.isHidden = true
        }
    }
}

extension AddPostViewController: UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if postMediaCollectionView == collectionView {
            if isEditPost {
                return postViewModule.postDetail.data?.galleries?.count ?? 0
            } else {
                return displayImages.count
            }
        } else {
            return selectedUser.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if postMediaCollectionView == collectionView {
            let cell = postMediaCollectionView.dequeue(cellId: .postMediaPlayerCollectionView, indexPath: indexPath) as! PostMediaPlayerCollectionView
            if isEditPost {
                if let postMedia = postViewModule.postDetail.data?.galleries {
                    cell.player.pause()
                    cell.setupUI(postMedias: postMedia,indexPath: indexPath)
                }
                return cell
            } else {
                cell.player.pause()
                cell.postImageView.image = displayImages[indexPath.item]
                return cell
            }
        } else {
            let cell = collectionView.dequeue(cellId: .SkillCategoryCollectionView, indexPath: indexPath) as! SkillCategoryCollectionView
            cell.categoryLabel.text = selectedUser[indexPath.item].first_name
            cell.checkmarkImageView.image = UIImage(named: "ic_round_selected")
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if postMediaCollectionView == collectionView {
            return CGSize(width: postMediaCollectionView.frame.width, height: postMediaCollectionView.frame.height)
        } else {
            // Calculate dynamic size based on text content
            let name = selectedUser[indexPath.item].first_name
            let width = (name?.size(withAttributes: [NSAttributedString.Key.font : UIFont().regular(for: FontSize.size_16)]).width ?? 0) + 60 // Add padding to the cell
            return CGSize(width: width, height: 40)
        }
    }
    
    // Set the minimum spacing between cells
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        if postMediaCollectionView != collectionView {
            return 10 // Space between items in the same row
        } else {
            return 0
        }
    }
    
    // Set the minimum line spacing (vertical) between rows
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        if postMediaCollectionView != collectionView {
            return 10 // Space between rows
        } else {
            return 0
        }
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let pageWidth = postMediaCollectionView.frame.size.width
        let currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
        
        // Update the page control
        pageController.currentPage = currentPage
    }
}

extension AddPostViewController: PHPickerViewControllerDelegate {
    @available(iOS 14.0, *)
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        // Dismiss the picker when done
        picker.dismiss(animated: true, completion: nil)
        
        // Process the selected items
        for result in results {
            // If the selected item is an image or video
            result.itemProvider.loadFileRepresentation(forTypeIdentifier: "public.image") { url, error in
                if let url = url {
                    do {
                        // Load the image from the URL
                        let imageData = try Data(contentsOf: url)
                        if let image = UIImage(data: imageData) {
                            // Compress the image to 50% quality
                            self.displayImages.append(image)
//                            self.postMediaCollectionView.reloadData()
                            if let compressedData = image.jpegData(compressionQuality: 0.5) {
                                self.imagesData.append(compressedData)
                            }
                        } else {
                            print("Failed to load image from data.")
                        }
                    } catch {
                        print("Error loading image from URL: \(error)")
                    }
                }
            }
            
            result.itemProvider.loadFileRepresentation(forTypeIdentifier: "public.movie") { url, error in
                if let url = url {
                    print("Picked video URL: \(url)")
                    do {
                        // Load the image from the URL
                        print("Picked video URL: \(url)")
                        let outputMp4URL = self.getDocumentsDirectory().appendingPathComponent("output.mp4")
                        self.convertMovToMp4(inputURL: url, outputURL: outputMp4URL) { success, error in
                            do {
                                if success {
                                    let videoData = try Data(contentsOf: outputMp4URL)
                                    self.videoData.append(videoData)
                                } else if let error = error {
                                    print("Error converting video: \(error.localizedDescription)")
                                }
                            } catch {
                                print("Error loading video data: \(error.localizedDescription)")
                            }
                        }
                    } catch {
                        print("Error loading image from URL: \(error)")
                    }
                }
            }
        }
    }
    
    func convertMovToMp4(inputURL: URL, outputURL: URL, completion: @escaping (Bool, Error?) -> Void) {
        let fileSize = getFileSize(for: inputURL)
        
        // Check if the file size is greater than 10 MB (10 * 1024 * 1024 bytes)
        if fileSize > 10 * 1024 * 1024 {
            DispatchQueue.main.async {
                self.showAlert(title: "COMEN_ALERT".localized , message: "The video file is larger than 10 MB. Please select a smaller file.")
            }
            completion(false, nil) // Call completion with failure
            return
        }
        
        
        let asset = AVAsset(url: inputURL)

        // Check if the asset is playable
        if !asset.isPlayable {
            print("The asset is not playable, check the file format")
            completion(false, nil)
            return
        }

        guard let exportSession = AVAssetExportSession(asset: asset, presetName: AVAssetExportPresetLowQuality) else {
            print("Could not create AVAssetExportSession")
            completion(false, nil)
            return
        }

        exportSession.outputURL = outputURL
        exportSession.outputFileType = .mp4
        exportSession.shouldOptimizeForNetworkUse = false // Optional, set to true if needed

        // Remove existing file if necessary
        if FileManager.default.fileExists(atPath: outputURL.path) {
            do {
                try FileManager.default.removeItem(at: outputURL)
            } catch {
                print("Error removing existing file: \(error.localizedDescription)")
            }
        }

        exportSession.exportAsynchronously {
            switch exportSession.status {
            case .completed:
                print("Conversion successful!")
                completion(true, nil)
            case .failed:
                if let error = exportSession.error {
                    print("Conversion failed with error: \(error.localizedDescription)")
                    completion(false, error)
                }
            case .cancelled:
                print("Conversion cancelled")
                completion(false, nil)
            default:
                break
            }
        }
    }
    
    // Helper function to get the file size
    func getFileSize(for url: URL) -> Int64 {
        do {
            let fileAttributes = try FileManager.default.attributesOfItem(atPath: url.path)
            if let fileSize = fileAttributes[FileAttributeKey.size] as? Int64 {
                return fileSize
            } else {
                return 0
            }
        } catch {
            print("Error retrieving file size: \(error.localizedDescription)")
            return 0
        }
    }
    
    // Helper function to get the documents directory
    func getDocumentsDirectory() -> URL {
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        return paths[0]
    }
}
