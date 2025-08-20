//
//  RegisterViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 23/09/24.
//

import UIKit
import GooglePlaces

class RegisterViewController: UIViewController {
    
    @IBOutlet weak var lastNameErrorLabel: UILabel!
    @IBOutlet weak var passwordErrorLabel: UILabel!
    @IBOutlet weak var abnErrorLabel: UILabel!
    @IBOutlet weak var addressErrorLabel: UILabel!
    @IBOutlet weak var phoneNumberErrorLabel: UILabel!
    @IBOutlet weak var emailAddressErrorLabel: UILabel!
    @IBOutlet weak var firstNameErrorLabel: UILabel!
    
    @IBOutlet weak var passwordHideUnhideButton: UIButton!
    @IBOutlet weak var signInLabel: UILabel!
    @IBOutlet weak var registerButton: UIButton!
    @IBOutlet weak var firstNameHoldView: UIView!
    @IBOutlet weak var firstNameTF: UITextField!
    @IBOutlet weak var firstNameLabel: UILabel!
    @IBOutlet weak var passwordInfoPopupButton: UIButton!
    @IBOutlet weak var lastNameHoldView: UIView!
    @IBOutlet weak var lastNameTF: UITextField!
    @IBOutlet weak var lastNameLabel: UILabel!
    
    @IBOutlet weak var passwordInfoBackView: UIView!
    @IBOutlet weak var passwordInfoInnerView: UIView!
    @IBOutlet weak var hideInfoButton: UIButton!
    
    @IBOutlet weak var emailAddressHoldView: UIView!
    @IBOutlet weak var emailAddressTF: UITextField!
    @IBOutlet weak var emailAddressLabel: UILabel!
    
    @IBOutlet weak var phoneNumberHoldView: UIView!
    @IBOutlet weak var phoneNumberTF: UITextField!
    @IBOutlet weak var phoneNumberLabel: UILabel!
    
    @IBOutlet weak var addressHoldView: UIView!
    @IBOutlet weak var addressTF: UITextField!
    @IBOutlet weak var addressLabel: UILabel!
    @IBOutlet weak var termsConditionLabel: UILabel!
    @IBOutlet weak var termsConditionButton: UIButton!

    @IBOutlet weak var abnNumHoldView: UIView!
    @IBOutlet weak var abnNumTF: UITextField!
    @IBOutlet weak var abnNumLabel: UILabel!
    
    @IBOutlet weak var passwordHoldView: UIView!
    @IBOutlet weak var passwordNumTF: UITextField!
    @IBOutlet weak var passwordLabel: UILabel!
    
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var subTitleLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var topHoldBGImageView: UIImageView!
    @IBOutlet weak var topHoldView: UIView!
    
    //MARK: - Variables
    var userLoginModule = LoginViewModule()
    var addressPostalCode : String = ""
    var isTermsConditionAccept : Bool = false
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
    }
    
    func setupUI () {
        topHoldView.layer.cornerRadius = 30
        topHoldView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        topHoldBGImageView.layer.cornerRadius = 30
        topHoldBGImageView.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        passwordInfoInnerView.layer.cornerRadius = 16.0
        passwordInfoInnerView.layer.masksToBounds = true
        self.passwordInfoBackView.backgroundColor = UIColor.init(red: 0, green: 0, blue: 0, alpha: 0.3)
        titleLabel.text = "HELLO_TEXT".localized
        subTitleLabel.text = "REGISTAION_SUBTITLE".localized
        scrollView.setContentOffset(.zero, animated: false)
        
        firstNameTF.placeholder = "COMAN_ENTER_FIRST_NAME".localized
        firstNameTF.delegate = self
        firstNameTF.font = UIFont().Bold(for: .size_16)
        firstNameLabel.text = "COMAN_FIRST_NAME".localized
        firstNameHoldView.layer.cornerRadius = firstNameHoldView.frame.height / 2
        firstNameHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        firstNameHoldView.layer.borderWidth = 1
        
        lastNameTF.placeholder = "COMAN_ENTER_LAST_NAME".localized
        lastNameTF.delegate = self
        lastNameTF.font = UIFont().Bold(for: .size_16)
        lastNameLabel.text = "COMAN_LAST_NAME".localized
        lastNameHoldView.layer.cornerRadius = lastNameHoldView.frame.height / 2
        lastNameHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        lastNameHoldView.layer.borderWidth = 1
        
        emailAddressTF.placeholder = "COMAN_ENTER_EMAIL_ADDRESS".localized
        emailAddressTF.delegate = self
        emailAddressTF.font = UIFont().Bold(for: .size_16)
        emailAddressLabel.text = "COMAN_EMAIL_ADDRESS".localized
        emailAddressHoldView.layer.cornerRadius = emailAddressHoldView.frame.height / 2
        emailAddressHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        emailAddressHoldView.layer.borderWidth = 1
        
        phoneNumberTF.placeholder = "COMAN_ENTER_PHONE_NUMBER".localized
        phoneNumberTF.delegate = self
        phoneNumberTF.font = UIFont().Bold(for: .size_16)
        phoneNumberLabel.text = "COMAN_PHONE_NUMBERE".localized
        phoneNumberHoldView.layer.cornerRadius = phoneNumberHoldView.frame.height / 2
        phoneNumberHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        phoneNumberHoldView.layer.borderWidth = 1
        
        addressTF.placeholder = "COMAN_ENTER_ADDRESS".localized
        addressTF.delegate = self
        addressTF.font = UIFont().Bold(for: .size_16)
        addressLabel.text = "COMAN_ADDRESS_SIGNUP".localized
        addressHoldView.layer.cornerRadius = addressHoldView.frame.height / 2
        addressHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        addressHoldView.layer.borderWidth = 1
        
        abnNumTF.placeholder = "COMAN_ENTER_ABN".localized
        abnNumTF.delegate = self
        abnNumTF.font = UIFont().Bold(for: .size_16)
        abnNumLabel.text = "COMAN_ABN".localized
        abnNumHoldView.layer.cornerRadius = abnNumHoldView.frame.height / 2
        abnNumHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        abnNumHoldView.layer.borderWidth = 1
        
        passwordNumTF.placeholder = "COMAN_ENTER_PASSWORD".localized
        passwordNumTF.delegate = self
        passwordNumTF.font = UIFont().Bold(for: .size_16)
        passwordLabel.text = "COMAN_PASSWORD".localized
        passwordHoldView.layer.cornerRadius = passwordHoldView.frame.height / 2
        passwordHoldView.layer.borderColor = UIColor.borderColor?.cgColor
        passwordHoldView.layer.borderWidth = 1
        
        registerButton.layer.cornerRadius = registerButton.frame.height / 2
        registerButton.setTitle("COMAN_REGISTER".localized, for: .normal)
        registerButton.titleLabel?.font = UIFont().Bold(for: .size_15)
        
        // SIGN_IN Label
        let attributedString = NSMutableAttributedString(string: "ALREADY_SIGN_IN_MES".localized)
        let resendRange = ("ALREADY_SIGN_IN_MES".localized as NSString).range(of: "COMEN_SIGN_IN".localized)
        let firstRange = ("ALREADY_SIGN_IN_MES".localized as NSString).range(of: "COMEN_SIGN_IN_FIRST_TEXT".localized)
        attributedString.addAttribute(.foregroundColor, value: UIColor.appBlue, range: resendRange)
        attributedString.addAttribute(.foregroundColor, value: UIColor.appGrayColor?.cgColor ?? UIColor.black, range: firstRange)
        signInLabel.attributedText = attributedString
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapOnLabel(_:)))
        signInLabel.addGestureRecognizer(tapGesture)
        signInLabel.isUserInteractionEnabled = true
        
        // termsCondition Label
        let fullText = "TERMS_CONDITIONS_STRING".localized
        let termsText = "TERMS_CONDITIONS".localized
        let prefixText = "TERMS_CONDITIONS_FIRST_TEXT".localized

        let attributedStringTerms = NSMutableAttributedString(string: fullText)

        let termsRange = (fullText as NSString).range(of: termsText)
        let prefixRange = (fullText as NSString).range(of: prefixText)

        attributedStringTerms.addAttribute(.foregroundColor, value: UIColor.red, range: termsRange)
        attributedStringTerms.addAttribute(.foregroundColor, value: UIColor.appGrayColor ?? UIColor.black, range: prefixRange)

        termsConditionLabel.attributedText = attributedStringTerms
        termsConditionLabel.isUserInteractionEnabled = true
        termsConditionLabel.numberOfLines = 0
        
        let tapGestureTerms = UITapGestureRecognizer(target: self, action: #selector(handleTermsConditionsTapOnLabel(_:)))
        termsConditionLabel.addGestureRecognizer(tapGestureTerms)
        
        self.firstNameErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.firstNameErrorLabel.text = "".localized
        
        self.lastNameErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.lastNameErrorLabel.text = "".localized
        
        self.emailAddressErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.emailAddressErrorLabel.text = "".localized
        
        self.phoneNumberErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.phoneNumberErrorLabel.text = "".localized
        
        self.addressErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.addressErrorLabel.text = "".localized
        
        self.abnErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.abnErrorLabel.text = "".localized
        
        self.passwordErrorLabel.font = UIFont().regular(for: FontSize.size_12)
        self.passwordErrorLabel.text = "".localized
    }
    
    // Register API Calling
    func userRegister(email : String,password : String,firstName : String,lastName : String,mobile: String,address: String,abn_acn:String, postalCode:String){
        showLoder()
        let param : [String : Any] = ["email" : email , "password" : password,"first_name":firstName,"last_name": lastName,"mobile": mobile.replacingOccurrences(of: " ", with: ""),"address": address,"pincode": postalCode,"abn_acn": abn_acn,"os":"ios","device_token":UserDefaultsHelper.share.getFCMTokon(key: .fcmDetail)]
        userLoginModule.userRegister(params: param) { data, status, mes in
            hideLoader()
            if data?.status ?? false {
                guard let vc = self.loadViewController(Storyboard: .main, ViewController: .GetYourCodeViewController) as? GetYourCodeViewController else {
                    return
                }
                UserDefaultsHelper.share.storeModelToUserDefault(userData: data, key: .userDetail)
                vc.otpVerifyFlow = .register
                vc.userMail = data?.data?.email ?? ""
                self.navigationController?.pushViewController(vc, animated: true)
            }else {
                self.showAlert(title: "COMEN_ALERT".localized, message: status ?? "" )
            }
        }
    }
    
    // Function to handle the tap on the label
    @objc func handleTapOnLabel(_ gesture: UITapGestureRecognizer) {
        popViewController()
    }
    
    @objc func handleTermsConditionsTapOnLabel(_ gesture: UITapGestureRecognizer) {
        guard let label = gesture.view as? UILabel,
              let attributedText = label.attributedText else { return }

        // Setup layout
        let textStorage = NSTextStorage(attributedString: attributedText)
        let layoutManager = NSLayoutManager()
        let textContainer = NSTextContainer(size: CGSize(width: label.bounds.width, height: CGFloat.greatestFiniteMagnitude))
        textContainer.lineFragmentPadding = 0
        textContainer.maximumNumberOfLines = label.numberOfLines
        textContainer.lineBreakMode = label.lineBreakMode

        layoutManager.addTextContainer(textContainer)
        textStorage.addLayoutManager(layoutManager)

        // Match label's font to avoid incorrect layout
        let fullRange = NSRange(location: 0, length: attributedText.length)
        textStorage.addAttribute(.font, value: label.font ?? UIFont.systemFont(ofSize: 14), range: fullRange)

        let tapLocation = gesture.location(in: label)

        // Calculate accurate offset (needed for multi-line text alignment)
        let usedRect = layoutManager.usedRect(for: textContainer)
        let xOffset: CGFloat
        switch label.textAlignment {
        case .center:
            xOffset = (label.bounds.width - usedRect.width) / 2.0
        case .right:
            xOffset = (label.bounds.width - usedRect.width)
        default:
            xOffset = 0
        }

        let yOffset = (label.bounds.height - usedRect.height) / 2.0
        let adjustedLocation = CGPoint(x: tapLocation.x - xOffset, y: tapLocation.y - yOffset)

        let characterIndex = layoutManager.characterIndex(for: adjustedLocation, in: textContainer, fractionOfDistanceBetweenInsertionPoints: nil)

        // Get range of tappable text
        let fullString = attributedText.string
        let tapRange = (fullString as NSString).range(of: "Terms & Conditions")

        if NSLocationInRange(characterIndex, tapRange) {
            print("✅ Tapped Terms & Conditions only")
            showTerms()
        } else {
            print("❌ Ignored tap outside Terms")
        }
    }
    
    func showTerms() {
        // handle T&C tap
        guard let vc = self.loadViewController(Storyboard: .home, ViewController: .webViewConrtoller) as? WebViewConrtoller else {
            return
        }
        vc.sourceView = "Register"
        vc.sideMenuType = .terms
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func termsConditionButtonclick(_ sender: Any) {
        // Update image if needed
        if isTermsConditionAccept == false {
            isTermsConditionAccept = true
        } else {
            isTermsConditionAccept = false
        }
        let iconImage = isTermsConditionAccept == true ? UIImage(named: "ic_checkmark.png") : UIImage(named: "ic_uncheckmark.png")!
        termsConditionButton.setImage(iconImage, for: .normal)
        termsConditionButton.setImage(iconImage, for: .selected)
        termsConditionButton.setImage(iconImage, for: .highlighted)

    }
    
    @IBAction func hideInfoButtonAction(_ sender: Any) {
        passwordInfoBackView.isHidden = true
    }
    
    @IBAction func registerButtonAction(_ sender: Any) {
        if firstNameTF.text?.isEmpty == true {
            self.firstNameErrorLabel.text = "COMEN_FIRSTNAME_EMPTY".localized
        } else {
            self.firstNameErrorLabel.text = ""
        }
        
        if lastNameTF.text?.isEmpty == true {
            self.lastNameErrorLabel.text = "COMEN_LASTNAME_EMPTY".localized
        } else {
            self.lastNameErrorLabel.text = ""
        }
        
        if emailAddressTF.text?.isEmpty == true {
            emailAddressErrorLabel.text = "COMEN_EMAIL_ADDRESS_EMPTY".localized
        } else {
            self.emailAddressErrorLabel.text = ""
        }
        
        if emailAddressTF.text?.isValidEmail() == false {
            emailAddressErrorLabel.text = "COMEN_EMAIL_VALIDATION".localized
        } else {
            self.emailAddressErrorLabel.text = ""
        }
        
//        if phoneNumberTF.text?.isEmpty == true {
//            phoneNumberErrorLabel.text = "COMEN_PHONE_NO_EMPTY".localized
//        } else {
            self.phoneNumberErrorLabel.text = ""
//        }
        
//        if phoneNumberTF.text?.isValidPhone() == false {
//            phoneNumberErrorLabel.text = "COMEN_PHONE_NO_VALIDATION".localized
//        } else {
//            self.phoneNumberErrorLabel.text = ""
//        }
        
//        if addressTF.text?.isEmpty == true {
//            addressErrorLabel.text = "COMEN_ADDRESS_EPMTY".localized
//        } else {
            self.addressErrorLabel.text = ""
//        }
        
//        if addressPostalCode == "" {
//            addressErrorLabel.text = "COMEN_ADDRESS_VALID".localized
//        } else {
            self.addressErrorLabel.text = ""
//        }
//        
//        if abnNumTF.text?.count ?? 0 < 9 || abnNumTF.text?.count ?? 0 > 11 {
//            abnErrorLabel.text = "COMEN_ABN_NO_VALIDATION".localized
//        } else {
            self.abnErrorLabel.text = ""
//        }
        
        if passwordNumTF.text?.isEmpty == true {
            passwordErrorLabel.text = "COMEN_PASSWORD_ADDRESS_EMPTY".localized
        } else {
            self.passwordErrorLabel.text = ""
        }
        
//        if passwordNumTF.text?.validatePassword() == false {
//            passwordErrorLabel.text = "COMEN_PASSWORD_VALIDATION".localized
//        } else {
//            self.passwordErrorLabel.text = ""
//        }
        
        if passwordErrorLabel.text?.isEmpty == false ||
        emailAddressErrorLabel.text?.isEmpty == false ||
        lastNameErrorLabel.text?.isEmpty == false ||
        firstNameErrorLabel.text?.isEmpty == false  {
            return
        }
        
//        if passwordErrorLabel.text?.isEmpty == false ||
//        abnErrorLabel.text?.isEmpty == false ||
//        addressErrorLabel.text?.isEmpty == false ||
//        phoneNumberErrorLabel.text?.isEmpty == false ||
//        emailAddressErrorLabel.text?.isEmpty == false ||
//        lastNameErrorLabel.text?.isEmpty == false ||
//        firstNameErrorLabel.text?.isEmpty == false  {
//            return
//        }
        
        if isTermsConditionAccept == false {
            self.showAlert(title: "COMEN_ALERT".localized, message: "TERMS_AND_CONDITION_ERROR".localized)
            return
        }
        
        userRegister(email: emailAddressTF.text ?? "", password: passwordNumTF.text ?? "", firstName: (firstNameTF.text ?? "").capitalized , lastName: (lastNameTF.text ?? "").capitalized , mobile: phoneNumberTF.text ?? "", address: addressTF.text ?? "", abn_acn: abnNumTF.text ?? "", postalCode: addressPostalCode)
    }
    
    @IBAction func passwordInfoPopupButtonAction(_ sender: Any) {
        passwordInfoBackView.isHidden = false
    }
    
    @IBAction func passwordHideUnhideButtonAction(_ sender: Any) {
        if passwordHideUnhideButton.isSelected{
            passwordHideUnhideButton.isSelected = false
            passwordNumTF.isSecureTextEntry = true
        }else{
            passwordHideUnhideButton.isSelected = true
            passwordNumTF.isSecureTextEntry = false
        }
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        popViewController()
    }
}

extension RegisterViewController : UITextFieldDelegate {
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        if addressTF == textField {
            let autocompleteController = GMSAutocompleteViewController()
            autocompleteController.delegate = self
            present(autocompleteController, animated: true, completion: nil)
            return false
        } else {
            return true
        }
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if firstNameTF == textField {
            self.firstNameErrorLabel.text = ""
        } else if lastNameTF == textField {
            lastNameErrorLabel.text = ""
        } else if emailAddressTF == textField {
            emailAddressErrorLabel.text = ""
        } else if phoneNumberTF == textField {
            phoneNumberErrorLabel.text = ""
        } else if addressTF == textField {
            addressErrorLabel.text = ""
        } else if abnNumTF == textField {
            abnErrorLabel.text = ""
        } else if passwordNumTF == textField {
            passwordErrorLabel.text = ""
        }
    }
}


extension RegisterViewController: GMSAutocompleteViewControllerDelegate {
    func viewController(_ viewController: GMSAutocompleteViewController, didAutocompleteWith place: GMSPlace) {
        dismiss(animated: true, completion: nil)
        if let postalCode = getPostalCode(from: place.addressComponents ?? []) {
            print("Postal Code: \(postalCode)")
            addressPostalCode = postalCode
        } else {
            print("Postal Code not found")
        }
        addressTF.text = place.formattedAddress ?? ""
    }
    
    func viewController(_ viewController: GMSAutocompleteViewController, didFailAutocompleteWithError error: any Error) {
        dismiss(animated: true, completion: nil)
        print("Error: ", error.localizedDescription)
    }
    
    func wasCancelled(_ viewController: GMSAutocompleteViewController) {
        dismiss(animated: true, completion: nil)
    }
    
    func getPostalCode(from addressComponents: [GMSAddressComponent]) -> String? {
        for component in addressComponents {
            if component.types.contains("postal_code") {
                return component.name
            }
        }
        return nil
    }
}
