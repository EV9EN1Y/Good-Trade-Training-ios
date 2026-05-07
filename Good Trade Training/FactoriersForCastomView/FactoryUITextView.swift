//
//  FoMenu.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 22.10.2024.
//

import Foundation
import UIKit

class FactoryUITextView {
    
    public func textFooting1( addSubview: UIView ) -> UITextView {
        
        let name = UITextView()
        
        name.text = "основания для входа:"
        name.textColor = .black
        name.textAlignment = .left
        name.font = .systemFont(ofSize: 15, weight: .light)
        name.backgroundColor = .white
        name.isScrollEnabled = false
        name.textContainer.maximumNumberOfLines = 0
        name.layer.cornerRadius = 5
        name.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview.addSubview(name)
    
        return name
    }
    
    //для торгового листа
    public func fabricTextFieldForWatchList( addSubview: UIView ) -> UITextView {
        
        let textField = UITextView()
        textField.textColor = .black
        textField.font = .systemFont(ofSize: 17, weight: .medium)
        textField.textAlignment = .left
        textField.backgroundColor = .white.withAlphaComponent(1)
        textField.layer.masksToBounds = true
        textField.layer.cornerRadius = 3
        textField.isUserInteractionEnabled = true
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.isScrollEnabled = false
        textField.text = ""
        addSubview.addSubview(textField)
        
        
        return textField
    }
    
    
}
