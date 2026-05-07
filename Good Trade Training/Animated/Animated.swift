//
//  animated.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 17.11.2024.
//

import Foundation
import UIKit


class Animated {
    
    
//MARK:  анимация при нажатии
   public func myStandardAnimated<T: UIView>(for animatedObject: T) {
       
        UIView.animate(withDuration: 0.2, animations: {
            animatedObject.transform = CGAffineTransform(scaleX: 0.8, y: 0.8) // уменьшение масштаба
        })
      //  print("анимация нажатия")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            self.buttonReleased(for: animatedObject) //MARK: вызов отпускания
        }
    }
    
    
    
    //MARK:  анимация при отпускании
    public func buttonReleased<T: UIView>(for animatedObject: T) {

        UIView.animate(withDuration: 0.2, animations: {
            animatedObject.transform = CGAffineTransform(scaleX: 1.0, y: 1.0) // возврат к оригинальному размеру
        }, completion: { _ in
            //действия по завершении анимации
        })
    }
    
    
    
    //MARK: для вращения лоадера
    func startRotatingAnimation(for view: UIView) {
        let rotationAnimation = CABasicAnimation(keyPath: "transform.rotation.z")
        rotationAnimation.toValue = NSNumber(value: Double.pi * 2) // 360 градусов
        rotationAnimation.duration = 1 // Длительность одного оборота
        rotationAnimation.isCumulative = true // Позволяет анимации продолжаться
        rotationAnimation.repeatCount = .infinity // Бесконечное повторение
        
        view.layer.add(rotationAnimation, forKey: "rotationAnimation")
    }

    
    
    
    
    
    
    
    
    //MARK: для кнопок меню сортировки анимация + смена цвета
    
    //MARK:  анимация при нажатии
                   
       public func myStandardAnimatedSort<T: UIView>(for animatedObject: T) {
           animatedObject.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 1)
            UIView.animate(withDuration: 0.1, animations: {
                animatedObject.transform = CGAffineTransform(scaleX: 0.8, y: 0.8) // уменьшение масштаба
            })
      
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                self.buttonReleasedSort(for: animatedObject) //MARK: вызов отпускания
            }
        }
        //MARK:  анимация при отпускании
        public func buttonReleasedSort<T: UIView>(for animatedObject: T) {
            animatedObject.backgroundColor = .gray.withAlphaComponent(0.6)
            UIView.animate(withDuration: 0.1, animations: {
                animatedObject.transform = CGAffineTransform(scaleX: 1.0, y: 1.0) // возврат к оригинальному размеру
            }, completion: { _ in
                
            })
        }
 
    
    
    
    
    //MARK: для кнопок футера сортировки анимация + смена цвета
    
    //MARK:  анимация при нажатии
       public func myStandardAnimatedFooter<T: UIView>(for animatedObject: T) {
           animatedObject.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 1)
            UIView.animate(withDuration: 0.1, animations: {
                animatedObject.transform = CGAffineTransform(scaleX: 0.8, y: 0.8) // уменьшение масштаба
            })
      //      print("анимация нажатия")
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                self.buttonReleasedSortFooter(for: animatedObject) //MARK: вызов отпускания
            }
        }
        //MARK:  анимация при отпускании
        public func buttonReleasedSortFooter<T: UIView>(for animatedObject: T) {
            animatedObject.backgroundColor = .clear
            UIView.animate(withDuration: 0.1, animations: {
                animatedObject.transform = CGAffineTransform(scaleX: 1.0, y: 1.0) // возврат к оригинальному размеру
            }, completion: { _ in
                //действия по завершении анимации
            })
        }
    
    
    
    
    
    //MARK: для анимированного увеличения ШИРИНЫ колонны графика
    func animatedLineChart2(viewObject: UIView, size: CGFloat, mainView: UIView, withDuration: CGFloat, completion: (() -> Void)? = nil) {
        if let widthConstraint = viewObject.constraints.first(where: { $0.firstAttribute == .width }) {
            widthConstraint.isActive = false
        }
        let newWidthConstraint = viewObject.widthAnchor.constraint(equalToConstant: size)
        newWidthConstraint.isActive = true
        
        // Анимация
        UIView.animate(withDuration: withDuration, delay: 0, options: [], animations: { // withDuration 1.5
            mainView.layoutIfNeeded()
        }, completion: { _ in
            // Вызов завершения, если он передан
            completion?()
        })
    }
    
}
