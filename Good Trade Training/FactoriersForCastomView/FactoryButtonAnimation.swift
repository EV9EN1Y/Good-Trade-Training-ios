//
//  ForButtons.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 22.10.2024.
//

import Foundation
import UIKit

class FactoryButtonAnimation: BaseViewController {
    
    let animated = Animated()
    
    static func createButton(text: String,
                             target: Any?,
                             action: Selector?,
                             nameImage: String,
                             for controlEvents: UIControl.Event = .touchUpInside) -> UIButton {
        
        
        let button = UIButton(type: .custom)
        
        
        
        // Убедитесь, что атрибуты очищены
        button.titleLabel?.attributedText = nil
        
        button.setTitle(text, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            button.heightAnchor.constraint(equalToConstant: 60)
        ])
        
        button.layer.cornerRadius = 25
        button.backgroundColor = .clear
        button.titleLabel?.font = UIFont.systemFont(ofSize: 24, weight: .thin)

        button.layer.masksToBounds = true
        button.contentHorizontalAlignment = .leading
        
        let image = UIImage(systemName: nameImage)?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 30, weight: .regular))
        button.setImage(image, for: .normal)
     //   button.setTitle("назад", for: .normal)
        button.tintColor = .white
        
        
        // нажатие
        button.addTarget(target, action: action ?? #selector(NSObject.emptySelector), for: controlEvents)
        
        
        // анимации
        button.addTarget(self, action: #selector(buttonPressed(_:)), for: .touchDown)
        button.addTarget(self, action: #selector(buttonReleased(_:)), for: [.touchUpInside, .touchUpOutside])
        
        return button
    }
    
    // Анимация при нажатии
    @objc private static func buttonPressed(_ sender: UIButton) {
        UIView.animate(withDuration: 0.1) {
            sender.transform = CGAffineTransform(scaleX: 0.95, y: 0.95) // Уменьшаем кнопку
            sender.alpha  = 0.9
            sender.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 0.9)
            
        }
    }
    
    // Анимация при отпускании кнопки
    @objc private static func buttonReleased(_ sender: UIButton) {
        UIView.animate(withDuration: 0.1) {
            sender.transform = CGAffineTransform.identity // Возвращаем к исходному размеру
           sender.alpha  = 1
            sender.backgroundColor = .clear //UIColor(red: 182/255, green: 187/255, blue: 196/255, alpha: 0.8)
        }
    }
    
    
    
    
    
    
    
    func createButtonForSetStopLoss(text: String) -> UIButton {
        
        let button2 = UIButton(type: .custom)
        let myAnimation = Animated()
        
        button2.titleLabel?.attributedText = nil
        
        button2.setTitle(text, for: .normal)
        button2.setTitleColor(.white, for: .normal)
        button2.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            button2.heightAnchor.constraint(equalToConstant: 25),
            button2.widthAnchor.constraint(equalToConstant: 70)
        ])
        
        button2.layer.cornerRadius = 25
        button2.backgroundColor = .clear
        button2.titleLabel?.font = UIFont.systemFont(ofSize: 24, weight: .thin)
        
        button2.layer.masksToBounds = true
        button2.contentHorizontalAlignment = .leading
        
        // анимации
        myAnimation.myStandardAnimated(for: button2) //  уменьшение / увеличение
        
        return button2
    }
    
  
    
    
    
    
    
}


// Расширение для NSObject для обработки пустых селекторов
extension NSObject {
    @objc func emptySelector() {}
}
