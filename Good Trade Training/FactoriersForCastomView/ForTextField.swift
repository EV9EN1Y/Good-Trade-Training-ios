//
//  ForTextField.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 22.10.2024.
//

import Foundation
import UIKit

class ForTextField{
    //MARK: ФАБРИКА ТЕКСТ-ФИЛДОВ
    public func fabricTextField( addSubview: UIView) -> UITextField {
        
        let textField = UITextField()
        textField.textColor = .black
        textField.font = .systemFont(ofSize: 16, weight: .black)
        textField.textAlignment = .center
        textField.backgroundColor = UIColor(red: 1, green: 1, blue: 1, alpha: 1)
        textField.layer.masksToBounds = true
        textField.layer.cornerRadius = 5
        textField.isUserInteractionEnabled = true
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.heightAnchor.constraint(equalToConstant: 25).isActive = true
        textField.text = ""
        addSubview.addSubview(textField)
        
        return textField
    }
    
    
    public func fabricTextField2( addSubview: UIView) -> UITextField {
        
        let textField = UITextField()
        textField.textColor = .black
        textField.font = .systemFont(ofSize: 16, weight: .black)
        textField.textAlignment = .center
        textField.backgroundColor = UIColor(red: 1, green: 1, blue: 1, alpha: 1)
        textField.layer.masksToBounds = true
        textField.layer.cornerRadius = 5
        textField.isUserInteractionEnabled = true
        textField.translatesAutoresizingMaskIntoConstraints = false      
        textField.text = ""
        addSubview.addSubview(textField)
        
        return textField
    }
    
    // для полей в окне прогнозирования
    public func fabricTextFieldForForecast( addSubview: UIView) -> UITextField {
        
        let textField = UITextField()
        textField.textColor = .black
        textField.font = .systemFont(ofSize: 16, weight: .black)
        textField.textAlignment = .center
        textField.backgroundColor = .white
        textField.layer.masksToBounds = true
        textField.layer.cornerRadius = 5
        textField.isUserInteractionEnabled = true
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.heightAnchor.constraint(equalToConstant: 30).isActive = true
        textField.placeholder = "введите значение:"
        textField.keyboardType = .decimalPad
        addSubview.addSubview(textField)
        
        return textField
    }
    
 
    
}

