//
//  Untitled 2.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 04.11.2024.
//
import CoreData
import UIKit

class CustomTableViewCell: UITableViewCell, UINavigationControllerDelegate, UITextViewDelegate {
    
    let mainViewCell = UIView()
    var text11 = UITextField()
    var labelData = UILabel()
    var labelName = UILabel()
    var labelRezalt = UILabel()
    var labelRezaltProcent = UILabel()
  
  //  private let
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.backgroundColor =  UIColor(red: 57/255, green: 62/255, blue: 70/255, alpha: 1)
        allViewsCell()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: вызов всех методов
    func allViewsCell() {
        mainView()
        setLabels()
       
    }
    
    private func mainView(){
        contentView.addSubview(mainViewCell)
        mainViewCell.translatesAutoresizingMaskIntoConstraints = false
        mainViewCell.backgroundColor =  .white.withAlphaComponent(1)
        mainViewCell.layer.cornerRadius = 8
        
    //    contentView.heightAnchor.constraint(equalToConstant: 37).isActive = true
        mainViewCell.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8).isActive = true
        mainViewCell.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -2).isActive = true
        mainViewCell.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10).isActive = true
        mainViewCell.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10).isActive = true
   
    }
    
    private func setLabels(){
        let factoryLabel = FactoryLabel()
        
        labelData = factoryLabel.fabricLabelForCellMain(addSubview: mainViewCell)
        labelName = factoryLabel.fabricLabelForCellMain(addSubview: mainViewCell)
        labelRezalt = factoryLabel.fabricLabelForCellMain(addSubview: mainViewCell)
        labelRezaltProcent  = factoryLabel.fabricLabelForCellMain(addSubview: mainViewCell)
        
        labelData.text = "data"
        labelName.text = "name"
        labelRezalt.text = "rezalt"
        labelRezaltProcent.text = "%"
        
        labelData.font = .systemFont(ofSize: 13, weight: .bold)
        labelName.font = .systemFont(ofSize: 16, weight: .bold)
        labelRezalt.font = .systemFont(ofSize: 16, weight: .bold)
        labelRezaltProcent.font = .systemFont(ofSize: 16, weight: .bold)
      
        labelName.textAlignment = .center
        labelData.textAlignment = .left
    
        labelData.backgroundColor =  .systemGray.withAlphaComponent(0.4)
        labelName.backgroundColor =   .systemGray.withAlphaComponent(0.4)
        labelRezalt.backgroundColor = UIColor(red: 1, green: 1, blue: 1, alpha: 0.7)
        labelRezaltProcent.backgroundColor = UIColor(red: 1, green: 1, blue: 1, alpha: 0.7)
  
        
        NSLayoutConstraint.activate([
            labelData.topAnchor.constraint(equalTo: mainViewCell.topAnchor, constant: 2),
            labelData.leadingAnchor.constraint(equalTo: mainViewCell.leadingAnchor, constant: 2),
            labelData.widthAnchor.constraint(equalToConstant: 105),
            labelData.bottomAnchor.constraint(equalTo: mainViewCell.bottomAnchor, constant: -2),
                        
            labelName.topAnchor.constraint(equalTo: mainViewCell.topAnchor, constant: 2),
            labelName.leadingAnchor.constraint(equalTo: labelData.trailingAnchor, constant: 2),
            labelName.trailingAnchor.constraint(equalTo: labelRezaltProcent.leadingAnchor, constant: -2),
            labelName.bottomAnchor.constraint(equalTo: mainViewCell.bottomAnchor, constant: -2),
            
            labelRezaltProcent.topAnchor.constraint(equalTo: mainViewCell.topAnchor, constant: 2),
            labelRezaltProcent.trailingAnchor.constraint(equalTo: labelRezalt.leadingAnchor, constant: -2),
            labelRezaltProcent.widthAnchor.constraint(equalToConstant: 70),
            labelRezaltProcent.bottomAnchor.constraint(equalTo: mainViewCell.bottomAnchor, constant: -2),
            
                       
            labelRezalt.topAnchor.constraint(equalTo: mainViewCell.topAnchor, constant: 2),
            labelRezalt.widthAnchor.constraint(equalToConstant: 95),
            labelRezalt.bottomAnchor.constraint(equalTo: mainViewCell.bottomAnchor, constant: -2),
            labelRezalt.trailingAnchor.constraint(equalTo: mainViewCell.trailingAnchor, constant: -2)
        ])
    }
    
   

    

}




















