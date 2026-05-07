//
//  ForLabel.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 22.10.2024.
//

import UIKit

class FactoryLabel: BaseViewController {
    
    let animated = Animated()
    
    //MARK: ФАБРИКА ЛЕБЛОВ
  
    public func fabricLabel( addSubview: UIView ) -> UILabel {
        
        let label = UILabel()
        addSubview.addSubview(label)
        label.textColor = .black
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textAlignment = .left
        label.backgroundColor = UIColor(red: 1, green: 1, blue: 1, alpha: 0.3) //серый
        label.layer.masksToBounds = true
        label.layer.cornerRadius = 5
        label.numberOfLines = 1
        label.translatesAutoresizingMaskIntoConstraints = false
        label.heightAnchor.constraint(equalToConstant: 25).isActive = true
        label.text = ""
        return label
    }
    
    public func fabricLabel2( addSubview: UIView ) -> UILabel {
        
        let label = UILabel()
        addSubview.addSubview(label)
        label.textColor = .black
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textAlignment = .left
        label.backgroundColor = UIColor(red: 1, green: 1, blue: 1, alpha: 0.3) //серый
        label.layer.masksToBounds = true
        label.layer.cornerRadius = 5
        label.numberOfLines = 2
        label.translatesAutoresizingMaskIntoConstraints = false
       // label.heightAnchor.constraint(equalToConstant: 25).isActive = true
        label.text = ""
        return label
    }
    
    
    public func fabricLabelForCellMain(
        addSubview: UIView
    ) -> UILabel {
        
        let label = UILabel()
        addSubview.addSubview(label)
        label.textColor = .black
        label.font = .systemFont(ofSize: 14, weight: .light)
        label.textAlignment = .center
        label.backgroundColor = UIColor(red: 1, green: 1, blue: 1, alpha: 0.3) //серый
        label.layer.masksToBounds = true
        label.layer.cornerRadius = 5
        label.numberOfLines = 1
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = ""
        return label
    }
    
    
    //заголовки для вью контроллеров статистика и прогнозирование
    public func fabricLabelForStatistiks(addSubview: UIView ) -> UILabel {
                
        let label = UILabel()
        addSubview.addSubview(label)
        label.textColor = .black.withAlphaComponent(0.8)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 20, weight: .medium)
        label.textAlignment = .center
        label.backgroundColor = .white.withAlphaComponent(0.8)
        label.numberOfLines = 4
        label.leadingAnchor.constraint(equalTo: addSubview.leadingAnchor, constant: 0).isActive = true
        label.trailingAnchor.constraint(equalTo: addSubview.trailingAnchor, constant: 0).isActive = true
        
        label.layer.cornerRadius = 7
        label.layer.masksToBounds = true
        label.text = ""
        return label
    }
    
    
    //заголовки для КАЛЕДАРЕЙ
    public func fabricLabelForStatistiks2(addSubview: UIView ) -> UILabel {
        
        let label = UILabel()
        addSubview.addSubview(label)
        label.textColor = .black.withAlphaComponent(0.8)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 20, weight: .medium)
        label.textAlignment = .center
        label.backgroundColor = .white.withAlphaComponent(0.8)
        label.numberOfLines = 4
        label.leadingAnchor.constraint(equalTo: addSubview.leadingAnchor, constant: 0).isActive = true
        label.trailingAnchor.constraint(equalTo: addSubview.trailingAnchor, constant: 0).isActive = true
        
        label.layer.cornerRadius = 7
        label.layer.masksToBounds = true
        label.text = ""
        return label
    }
    
    //описание для вью контроллеров статистика и прогнозирование
    public func fabricLabelForStatistiksDiscription(
        addSubview: UIView
    ) -> UILabel {
        
        let label = UILabel()
        addSubview.addSubview(label)
        label.textColor = .white
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textAlignment = .left
      
    
        label.numberOfLines = 4
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = ""
        return label
    }
    
    //для главной страницы для верхнейкарточки со статичтикой и графиком  ,без констрейнтов
    public func fabricLabelForMainViewStatistics(
        addSubview: UIView
    ) -> UILabel {
        
        let label = UILabel()
        addSubview.addSubview(label)
        label.textColor = .white
        label.font = .systemFont(ofSize: 15, weight: .medium)
        label.textAlignment = .left
      
    
        label.numberOfLines = 2
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = ""
        return label
    }
    
    // для пунктов меню выбора ошибок и вида сделки
    public func fabricLabelForChoiceMistakes( addSubview: UIView, text: String ) -> UIButton {
        
        let myBtn = UIButton()
        addSubview.addSubview(myBtn)
        myBtn.translatesAutoresizingMaskIntoConstraints = false
        myBtn.setTitle(text, for: .normal)
        myBtn.setTitleColor(.white, for: .normal)
        myBtn.contentHorizontalAlignment = .left
        myBtn.titleLabel?.numberOfLines = 3
        myBtn.layer.cornerRadius = 15
        myBtn.backgroundColor = .gray.withAlphaComponent(0.6)
        myBtn.layer.masksToBounds = true
        myBtn.titleLabel?.font = .systemFont(ofSize: 20, weight: .thin)
        let image = UIImage(systemName: "chevron.right")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 30, weight: .regular))
        myBtn.tintColor = .white
        myBtn.setImage(image, for: .normal)
        myBtn.leadingAnchor.constraint(equalTo: addSubview.leadingAnchor, constant: 15).isActive = true
        myBtn.trailingAnchor.constraint(equalTo: addSubview.trailingAnchor, constant: -15).isActive = true
        myBtn.heightAnchor.constraint(equalToConstant: 65).isActive = true
        return myBtn
    }
    
    
    
    
    //для шапки окна календарь (без констрейнтов)
    public func fabricLabelForCalendar(addSubview: UIView ) -> UILabel {
        
        let label = UILabel()
        addSubview.addSubview(label)
        label.textColor = .white.withAlphaComponent(1)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 14, weight: .thin)
        label.textAlignment = .center
        label.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 1)
        label.numberOfLines = 4

        label.layer.cornerRadius = 7
        label.layer.masksToBounds = true
        label.text = ""
        return label
    }
    
    
    
    
    
  }




        
