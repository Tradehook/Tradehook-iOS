//
//  OTP.swift
//  Betr
//
//  Created by Parveen Tyagi on 13/02/23.
//

import Foundation
import UIKit

//MARK: - OTPTextField protocol defines delegate for the OTPView class
@objc protocol OTPTextFieldDelegate: AnyObject {
    func didChangeText(otp: String,codeview: UIStackView)
    @objc optional func didFinishEnterOTP(otp: String)
}

/// OTPTextField class use to handle OTP
class OTPTextField: UITextField {
    var previousTextField: UITextField?
    var nextTextFiled: UITextField?
    override func deleteBackward() {
        text = ""
        previousTextField?.becomeFirstResponder()
    }
}

//MARK: - Custom OTPview Textfield
class OTPView: UIStackView {
 
    var textFieldArray = [OTPTextField]()
    var numberOfOTPdigit = 5
    var otpText = String()
    @IBInspectable var isSecure: Bool = false {
        didSet {
            secureText()
        }
    }
    weak var delegate: OTPTextFieldDelegate?
    
    // MARK: - Inits
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupStackView()
        setTextFields()
    }
    required init(coder: NSCoder) {
        super.init(coder: coder)
        setupStackView()
        setTextFields()
    }
    //To setup stackview
    private func setupStackView() {
        self.backgroundColor = .clear
        self.isUserInteractionEnabled = true
        self.translatesAutoresizingMaskIntoConstraints = false
        self.contentMode = .center
        self.distribution = .fillEqually
        self.spacing = 10
    }
     
    //To setup text fields
    private func setTextFields() {
        for i in 0..<numberOfOTPdigit {
            let field = OTPTextField()
//            field.font = .Inter.medium(for: .size_20)
            field.keyboardType = .numberPad
            textFieldArray.append(field)
            addArrangedSubview(field)
            field.delegate = self
            field.backgroundColor = .clear
            field.textAlignment = .center
            field.layer.cornerRadius = 8
            field.layer.borderColor = UIColor.borderColor?.cgColor
            field.layer.borderWidth = 1
            i != 0 ? (field.previousTextField = textFieldArray[i-1]) : ()
            i != 0 ? (textFieldArray[i-1].nextTextFiled = textFieldArray[i]) : ()
        }
    }
    
    /// secure text for passcode login
    func secureText() {
        for textfield in textFieldArray {
            textfield.isSecureTextEntry = true
        }
    }
    
    /// dismiss the keyboard
    func hideKeyboard() {
        for textfield in textFieldArray {
            textfield.resignFirstResponder()
        }
    }
    
    /// Shows the keyboard
    func showKeyboard() {
        textFieldArray.first?.becomeFirstResponder()
    }
    
    func clearText() {
        for textField in textFieldArray {
            textField.text = ""
        }
    }
}

//MARK: - Textfield Delegate method for OTPView Class
extension OTPView: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        guard let field = textField as? OTPTextField else {
            return true
        }
        if !string.isEmpty {
            var userInputPasscode = String()
            for subview in self.subviews {
                if let textField = subview as? UITextField {
                    let otpText = userInputPasscode + (textField.text ?? "")
                    userInputPasscode = otpText
                }
            }
            userInputPasscode = userInputPasscode + string

            let newText = userInputPasscode
            otpText = newText
            delegate?.didChangeText(otp: newText,codeview: self)
            field.text = string

            if field.nextTextFiled == nil{
                field.resignFirstResponder()
                delegate?.didFinishEnterOTP?(otp: newText)
            }
            field.nextTextFiled?.becomeFirstResponder()
            DispatchQueue.main.asyncAfter(deadline: .now() + .milliseconds(10)) {
                self.resetOTPTextAfter()
            }
            return true
        } else {
            if !otpText.isEmpty {
                otpText.removeLast()
                delegate?.didChangeText(otp: otpText,codeview: self)
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + .milliseconds(10)) {
                self.resetOTPTextAfter()
            }
        }
        return true
    }
    
    func resetOTPTextAfter(){
        var userInputPasscode = String()
        for subview in self.subviews {
            if let textField = subview as? UITextField {
                let otpText = userInputPasscode + (textField.text ?? "")
                userInputPasscode = otpText
            }
        }
        otpText = userInputPasscode
    }
    
    
}
