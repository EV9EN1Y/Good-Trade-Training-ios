//
//  CustomCalendar.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 23.12.2024.
//

import UIKit

class CustomCalendar: UITableViewCell, UINavigationControllerDelegate, UITextViewDelegate {
    
    let calendarViewController = CalendarViewController()
    
    
    var mon1 = UIView()
    var tue2 = UIView()
    var wed3 = UIView()
    var thu4 = UIView()
    var fri5 = UIView()
    var sat6 = UIView()
    var sun7 = UIView()
    
    var d1 = UILabel()
    var d2 = UILabel()
    var d3 = UILabel()
    var d4 = UILabel()
    var d5 = UILabel()
    var d6 = UILabel()
    var d7 = UILabel()

    var x = UIView()
    var x1 = UIView()
    var x2 = UIView()
    var x3 = UIView()
    var x4 = UIView()
    var x5 = UIView()
    var x6 = UIView()
    var x7 = UIView()
    var x8 = UIView()
    var x9 = UIView()
    var x10 = UIView()
    var x11 = UIView()
    
    var xSize: CGFloat = 1
    var ySize: CGFloat = 1
    
    var dayRez1 = UILabel()
    var dayRez2 = UILabel()
    var dayRez3 = UILabel()
    var dayRez4 = UILabel()
    var dayRez5 = UILabel()
    var dayRez6 = UILabel()
    var dayRez7 = UILabel()
    var dayRez8 = UILabel()
    var dayRez9 = UILabel()
    var dayRez10 = UILabel()
    var dayRez11 = UILabel()
    var dayRez12 = UILabel()
    var dayRez13 = UILabel()
    var dayRez14 = UILabel()
    var dayRez15 = UILabel()
    var dayRez16 = UILabel()
    var dayRez17 = UILabel()
    var dayRez18 = UILabel()
    var dayRez19 = UILabel()
    var dayRez20 = UILabel()
    var dayRez21 = UILabel()
    var dayRez22 = UILabel()
    var dayRez23 = UILabel()
    var dayRez24 = UILabel()
    var dayRez25 = UILabel()
    var dayRez26 = UILabel()
    var dayRez27 = UILabel()
    var dayRez28 = UILabel()
    var dayRez29 = UILabel()
    var dayRez30 = UILabel()
    var dayRez31 = UILabel()
    
     var rez1week = Double()
     var rez2week = Double()
     var rez3week = Double()
     var rez4week = Double()
     var rez5week = Double()
     var rezMounth = Double()
    
    private let mainViewCell = UIView()
    private let factoryLabel = FactoryLabel()
    var topLabelMounth = UILabel()
    
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.backgroundColor =  UIColor(red: 57/255, green: 62/266, blue: 70/255, alpha: 1)
        allOblect()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func allOblect(){
        setupContent()
        self.topObject()
    }
                                                                                                                                        
    private func  setupContent(){
        contentView.addSubview(mainViewCell)
        mainViewCell.translatesAutoresizingMaskIntoConstraints = false
        mainViewCell.backgroundColor = .white.withAlphaComponent(1)
        mainViewCell.layer.cornerRadius = 15
        
        mainViewCell.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 0).isActive = true
        mainViewCell.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40).isActive = true
        mainViewCell.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 5).isActive = true
        mainViewCell.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -5).isActive = true
        
        
    }
    
    func topObject(){
      
        topLabelMounth = factoryLabel.fabricLabelForStatistiks(addSubview: mainViewCell)
        topLabelMounth.backgroundColor =  UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 1)
        topLabelMounth.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        topLabelMounth.text = "МЕСЯЦ"
        topLabelMounth.textColor = .white
        topLabelMounth.topAnchor.constraint(equalTo: mainViewCell.topAnchor, constant: 0).isActive = true
        topLabelMounth.bottomAnchor.constraint(equalTo: mainViewCell.bottomAnchor, constant: -410).isActive = true
        
         xSize = contentView.frame.width / 7.5
         ySize = 52
        
        // топ дни недели
         mon1 = genericViewDaysTop(sizeX: xSize, sizeY: ySize, day: "ПН", addSub: mainViewCell)
        mon1.topAnchor.constraint(equalTo: topLabelMounth.bottomAnchor, constant: 20).isActive = true
        mon1.leadingAnchor.constraint(equalTo: mainViewCell.leadingAnchor, constant: 5).isActive = true
      
        
         tue2 = genericViewDaysTop(sizeX: xSize, sizeY: ySize, day: "ВТ", addSub: mainViewCell)
        tue2.topAnchor.constraint(equalTo: topLabelMounth.bottomAnchor, constant: 20).isActive = true
        tue2.leadingAnchor.constraint(equalTo: mon1.trailingAnchor, constant: 2).isActive = true
        
        
         wed3 = genericViewDaysTop(sizeX: xSize, sizeY: ySize, day: "СР", addSub: mainViewCell)
        wed3.topAnchor.constraint(equalTo: topLabelMounth.bottomAnchor, constant: 20).isActive = true
        wed3.leadingAnchor.constraint(equalTo: tue2.trailingAnchor, constant: 2).isActive = true
        
        
         thu4 = genericViewDaysTop(sizeX: xSize, sizeY: ySize, day: "ЧТ", addSub: mainViewCell)
        thu4.topAnchor.constraint(equalTo: topLabelMounth.bottomAnchor, constant: 20).isActive = true
        thu4.leadingAnchor.constraint(equalTo: wed3.trailingAnchor, constant: 2).isActive = true
        
        
         fri5 = genericViewDaysTop(sizeX: xSize, sizeY: ySize, day: "ПТ", addSub: mainViewCell)
        fri5.topAnchor.constraint(equalTo: topLabelMounth.bottomAnchor, constant: 20).isActive = true
        fri5.leadingAnchor.constraint(equalTo: thu4.trailingAnchor, constant: 2).isActive = true
       
        
        sat6 = genericViewDaysTop(sizeX: xSize, sizeY: ySize, day: "СБ", addSub: mainViewCell)
        sat6.topAnchor.constraint(equalTo: topLabelMounth.bottomAnchor, constant: 20).isActive = true
        sat6.leadingAnchor.constraint(equalTo: fri5.trailingAnchor, constant: 2).isActive = true
        
    
         sun7 = genericViewDaysTop(sizeX: xSize, sizeY: ySize, day: "ВС", addSub: mainViewCell)
        sun7.topAnchor.constraint(equalTo: topLabelMounth.bottomAnchor, constant: 20).isActive = true
        sun7.leadingAnchor.constraint(equalTo: sat6.trailingAnchor, constant: 2).isActive = true
       
        DispatchQueue.main.async {
            _ = self.self.labelWeek(text: self.d1.text ?? "^", view: self.mon1)
            _ = self.self.labelWeek(text: self.d2.text ?? "^", view: self.tue2)
            _ = self.self.labelWeek(text: self.d3.text ?? "^", view: self.wed3)
            _ = self.self.labelWeek(text: self.d4.text ?? "^", view: self.thu4)
            _ = self.self.labelWeek(text: self.d5.text ?? "^", view: self.fri5)
            _ = self.self.labelWeek(text: self.d6.text ?? "^", view: self.sat6)
            _ = self.self.labelWeek(text: self.d7.text ?? "^", view: self.sun7)
        }
        
       // итоги
            self.x = self.genericViewDaysRight(sizeX: xSize * 1.2, sizeY: ySize, day: "итогo", addSub: self.mainViewCell)
            self.x.topAnchor.constraint(equalTo: self.topLabelMounth.bottomAnchor, constant: 20).isActive = true
            self.x.leadingAnchor.constraint(equalTo: sun7.trailingAnchor, constant: 2).isActive = true
            self.x.trailingAnchor.constraint(equalTo: mainViewCell.trailingAnchor, constant: -2).isActive = true
            _ = self.labelWeek(text: "итоги", view: x)
        
            // итоги каждой недели
            self.x1 = self.genericViewDaysRight(sizeX: xSize * 1.2, sizeY: ySize, day: "\(self.rez1week)", addSub: self.mainViewCell)
            self.x1.topAnchor.constraint(equalTo: self.x.bottomAnchor, constant: 2).isActive = true
            self.x1.leadingAnchor.constraint(equalTo: self.x.leadingAnchor, constant: 0).isActive = true
            self.x1.trailingAnchor.constraint(equalTo: mainViewCell.trailingAnchor, constant: -2).isActive = true
        DispatchQueue.main.async {
            self.rez1week > 0 ? (self.x1.backgroundColor = .systemGreen.withAlphaComponent(0.5)) : (self.x1.backgroundColor = .systemRed.withAlphaComponent(0.5))
            self.rez1week == 0 ? (self.x1.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 0.6)) : ()
            let r1 = self.labelWeek(text: "\(self.rez1week)", view: self.x1)
            r1.textColor = .black
        }
            
            self.x2 = self.genericViewDaysRight(sizeX: xSize * 1.2, sizeY: ySize, day: "\(self.rez2week)", addSub: self.mainViewCell)
            self.x2.topAnchor.constraint(equalTo: self.x1.bottomAnchor, constant: 2).isActive = true
            self.x2.leadingAnchor.constraint(equalTo: self.x1.leadingAnchor, constant: 0).isActive = true
            self.x2.trailingAnchor.constraint(equalTo: mainViewCell.trailingAnchor, constant: -2).isActive = true
        DispatchQueue.main.async {
            self.rez2week > 0 ? (self.x2.backgroundColor = .systemGreen.withAlphaComponent(0.5)) : (self.x2.backgroundColor = .systemRed.withAlphaComponent(0.5))
            self.rez2week == 0 ? (self.x2.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 0.6)) : ()
            let r2 = self.labelWeek(text: "\(self.rez2week)", view: self.x2)
            r2.textColor = .black
        }
            
            self.x3 = self.genericViewDaysRight(sizeX: xSize * 1.2, sizeY: ySize, day: "\(self.rez3week)", addSub: self.mainViewCell)
            self.x3.topAnchor.constraint(equalTo: self.x2.bottomAnchor, constant: 2).isActive = true
            self.x3.leadingAnchor.constraint(equalTo: self.x2.leadingAnchor, constant: 0).isActive = true
            self.x3.trailingAnchor.constraint(equalTo: mainViewCell.trailingAnchor, constant: -2).isActive = true
        DispatchQueue.main.async {
            self.rez3week > 0 ? (self.x3.backgroundColor = .systemGreen.withAlphaComponent(0.5)) : (self.x3.backgroundColor = .systemRed.withAlphaComponent(0.5))
            self.rez3week == 0 ? (self.x3.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 0.6)) : ()
            let r3 = self.labelWeek(text: "\(self.rez3week)", view: self.x3)
            r3.textColor = .black
        }
            
            self.x4 = self.genericViewDaysRight(sizeX: xSize * 1.2, sizeY: ySize, day: "\(self.rez4week)", addSub: self.mainViewCell)
            self.x4.topAnchor.constraint(equalTo: self.x3.bottomAnchor, constant: 2).isActive = true
            self.x4.leadingAnchor.constraint(equalTo: self.x3.leadingAnchor, constant: 0).isActive = true
            self.x4.trailingAnchor.constraint(equalTo: mainViewCell.trailingAnchor, constant: -2).isActive = true
        DispatchQueue.main.async {
            self.rez4week > 0 ? (self.x4.backgroundColor = .systemGreen.withAlphaComponent(0.5)) : (self.x4.backgroundColor = .systemRed.withAlphaComponent(0.5))
            self.rez4week == 0 ? (self.x4.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 0.6)) : ()
            let r4 = self.labelWeek(text: "\(self.rez4week)", view: self.x4)
            r4.textColor = .black
        }
            
            self.x5 = self.genericViewDaysRight(sizeX: xSize * 1.2, sizeY: ySize, day: "\(self.rez5week)", addSub: self.mainViewCell)
            self.x5.topAnchor.constraint(equalTo: self.x4.bottomAnchor, constant: 2).isActive = true
            self.x5.leadingAnchor.constraint(equalTo: self.x4.leadingAnchor, constant: 0).isActive = true
            self.x5.trailingAnchor.constraint(equalTo: mainViewCell.trailingAnchor, constant: -2).isActive = true
        DispatchQueue.main.async {
            self.rez5week > 0 ? (self.x5.backgroundColor = .systemGreen.withAlphaComponent(0.5)) : (self.x5.backgroundColor = .systemRed.withAlphaComponent(0.5))
            self.rez5week == 0 ? (self.x5.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 0.6)) : ()
            let r5 = self.labelWeek(text: "\(self.rez5week)", view: self.x5)
            r5.textColor = .black
        }
        
        
        // неделя 1
        let  day1 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez1.text ?? "", day: "1", addSub: mainViewCell)
        day1.leadingAnchor.constraint(equalTo: mainViewCell.leadingAnchor, constant: 5).isActive = true
        day1.topAnchor.constraint(equalTo: mon1.bottomAnchor, constant: 2).isActive = true
        dayRez1 = labelDownCellDay(text: "0.1", viewAdd: day1)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez1, view: day1) }
        
        
        let day2 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez2.text ?? "", day: "2", addSub: mainViewCell)
        day2.leadingAnchor.constraint(equalTo: day1.trailingAnchor, constant: 2).isActive = true
        day2.topAnchor.constraint(equalTo: mon1.bottomAnchor, constant: 2).isActive = true
        dayRez2 = labelDownCellDay(text: "", viewAdd: day2)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez2, view: day2) }
        
        let  day3 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez3.text ?? "", day: "3", addSub: mainViewCell)
        day3.leadingAnchor.constraint(equalTo: day2.trailingAnchor, constant: 2).isActive = true
        day3.topAnchor.constraint(equalTo: mon1.bottomAnchor, constant: 2).isActive = true
        dayRez3 = labelDownCellDay(text: "", viewAdd: day3)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez3, view: day3) }
        
        let  day4 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez4.text ?? "", day: "4", addSub: mainViewCell)
        day4.leadingAnchor.constraint(equalTo: day3.trailingAnchor, constant: 2).isActive = true
        day4.topAnchor.constraint(equalTo: mon1.bottomAnchor, constant: 2).isActive = true
        dayRez4 = labelDownCellDay(text: "", viewAdd: day4)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez4, view: day4)}
        
        let  day5 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez5.text ?? "", day: "5", addSub: mainViewCell)
        day5.leadingAnchor.constraint(equalTo: day4.trailingAnchor, constant: 2).isActive = true
        day5.topAnchor.constraint(equalTo: mon1.bottomAnchor, constant: 2).isActive = true
        dayRez5 = labelDownCellDay(text: "", viewAdd: day5)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez5, view: day5)}
        
        let day6 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez6.text ?? "", day: "6", addSub: mainViewCell)
        day6.leadingAnchor.constraint(equalTo: day5.trailingAnchor, constant: 2).isActive = true
        day6.topAnchor.constraint(equalTo: mon1.bottomAnchor, constant: 2).isActive = true
        dayRez6 = labelDownCellDay(text: "", viewAdd: day6)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez6, view: day6)}
        
        let day7 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez7.text ?? "", day: "7", addSub: mainViewCell)
        day7.leadingAnchor.constraint(equalTo: day6.trailingAnchor, constant: 2).isActive = true
        day7.topAnchor.constraint(equalTo: mon1.bottomAnchor, constant: 2).isActive = true
        dayRez7 = labelDownCellDay(text: "", viewAdd: day7)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez7, view: day7)}
        
        
        // неделя 2
        let day8 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez8.text ?? "", day: "8", addSub: mainViewCell)
        day8.leadingAnchor.constraint(equalTo: mainViewCell.leadingAnchor, constant: 5).isActive = true
        day8.topAnchor.constraint(equalTo: day7.bottomAnchor, constant: 2).isActive = true
        dayRez8 = labelDownCellDay(text: "", viewAdd: day8)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez8, view: day8)}
        
        let day9 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez9.text ?? "", day: "9", addSub: mainViewCell)
        day9.leadingAnchor.constraint(equalTo: day1.trailingAnchor, constant: 2).isActive = true
        day9.topAnchor.constraint(equalTo: day7.bottomAnchor, constant: 2).isActive = true
        dayRez9 = labelDownCellDay(text: "", viewAdd: day9)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez9, view: day9)}
        
        let  day10 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez10.text ?? "", day: "10", addSub: mainViewCell)
        day10.leadingAnchor.constraint(equalTo: day2.trailingAnchor, constant: 2).isActive = true
        day10.topAnchor.constraint(equalTo: day7.bottomAnchor, constant: 2).isActive = true
        dayRez10 = labelDownCellDay(text: "", viewAdd: day10)
        DispatchQueue.main.async {  self.collorBack(label: self.dayRez10, view: day10)}
        
        let  day11 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez11.text ?? "", day: "11", addSub: mainViewCell)
        day11.leadingAnchor.constraint(equalTo: day3.trailingAnchor, constant: 2).isActive = true
        day11.topAnchor.constraint(equalTo: day7.bottomAnchor, constant: 2).isActive = true
        dayRez11 = labelDownCellDay(text: "", viewAdd: day11)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez11, view: day11)}
        
        let  day12 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez12.text ?? "", day: "12", addSub: mainViewCell)
        day12.leadingAnchor.constraint(equalTo: day4.trailingAnchor, constant: 2).isActive = true
        day12.topAnchor.constraint(equalTo: day7.bottomAnchor, constant: 2).isActive = true
        dayRez12 = labelDownCellDay(text: "", viewAdd: day12)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez12, view: day12)}
        
        let  day13 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez13.text ?? "", day: "13", addSub: mainViewCell)
        day13.leadingAnchor.constraint(equalTo: day5.trailingAnchor, constant: 2).isActive = true
        day13.topAnchor.constraint(equalTo: day7.bottomAnchor, constant: 2).isActive = true
        dayRez13 = labelDownCellDay(text: "", viewAdd: day13)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez13, view: day13)}
        
        let  day14 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez14.text ?? "", day: "14", addSub: mainViewCell)
        day14.leadingAnchor.constraint(equalTo: day6.trailingAnchor, constant: 2).isActive = true
        day14.topAnchor.constraint(equalTo: day7.bottomAnchor, constant: 2).isActive = true
        dayRez14 = labelDownCellDay(text: "", viewAdd: day14)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez14, view: day14)}
        
        
        // неделя 3
        let  day15 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez15.text ?? "", day: "15", addSub: mainViewCell)
        day15.leadingAnchor.constraint(equalTo: mainViewCell.leadingAnchor, constant: 5).isActive = true
        day15.topAnchor.constraint(equalTo: day14.bottomAnchor, constant: 2).isActive = true
        dayRez15 = labelDownCellDay(text: "", viewAdd: day15)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez15, view: day15)}
        
        let  day16 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez16.text ?? "", day: "16", addSub: mainViewCell)
        day16.leadingAnchor.constraint(equalTo: day1.trailingAnchor, constant: 2).isActive = true
        day16.topAnchor.constraint(equalTo: day14.bottomAnchor, constant: 2).isActive = true
        dayRez16 = labelDownCellDay(text: "", viewAdd: day16)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez16, view: day16)}
        
        let  day17 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez17.text ?? "", day: "17", addSub: mainViewCell)
        day17.leadingAnchor.constraint(equalTo: day2.trailingAnchor, constant: 2).isActive = true
        day17.topAnchor.constraint(equalTo: day14.bottomAnchor, constant: 2).isActive = true
        dayRez17 = labelDownCellDay(text: "", viewAdd: day17)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez17, view: day17)}
        
        let day18 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez18.text ?? "", day: "18", addSub: mainViewCell)
        day18.leadingAnchor.constraint(equalTo: day3.trailingAnchor, constant: 2).isActive = true
        day18.topAnchor.constraint(equalTo: day14.bottomAnchor, constant: 2).isActive = true
        dayRez18 = labelDownCellDay(text: "", viewAdd: day18)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez18, view: day18)}
        
        let  day19 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez19.text ?? "", day: "19", addSub: mainViewCell)
        day19.leadingAnchor.constraint(equalTo: day4.trailingAnchor, constant: 2).isActive = true
        day19.topAnchor.constraint(equalTo: day14.bottomAnchor, constant: 2).isActive = true
        dayRez19 = labelDownCellDay(text: "", viewAdd: day19)
        DispatchQueue.main.async {  self.collorBack(label: self.dayRez19, view: day19)}
        
        let   day20 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez20.text ?? "", day: "20", addSub: mainViewCell)
        day20.leadingAnchor.constraint(equalTo: day5.trailingAnchor, constant: 2).isActive = true
        day20.topAnchor.constraint(equalTo: day14.bottomAnchor, constant: 2).isActive = true
        dayRez20 = labelDownCellDay(text: "", viewAdd: day20)
        DispatchQueue.main.async {  self.collorBack(label: self.dayRez20, view: day20)}
        
        let   day21 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez21.text ?? "", day: "21", addSub: mainViewCell)
        day21.leadingAnchor.constraint(equalTo: day6.trailingAnchor, constant: 2).isActive = true
        day21.topAnchor.constraint(equalTo: day14.bottomAnchor, constant: 2).isActive = true
        dayRez21 = labelDownCellDay(text: "", viewAdd: day21)
        DispatchQueue.main.async {  self.collorBack(label: self.dayRez21, view: day21)}
        
        // неделя 4
        let   day22 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez22.text ?? "", day: "22", addSub: mainViewCell)
        day22.leadingAnchor.constraint(equalTo: mainViewCell.leadingAnchor, constant: 5).isActive = true
        day22.topAnchor.constraint(equalTo: day21.bottomAnchor, constant: 2).isActive = true
        dayRez22 = labelDownCellDay(text: "", viewAdd: day22)
        DispatchQueue.main.async {  self.collorBack(label: self.dayRez22, view: day22)}
        
        let   day23 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez23.text ?? "", day: "23", addSub: mainViewCell)
        day23.leadingAnchor.constraint(equalTo: day1.trailingAnchor, constant: 2).isActive = true
        day23.topAnchor.constraint(equalTo: day21.bottomAnchor, constant: 2).isActive = true
        dayRez23 = labelDownCellDay(text: "", viewAdd: day23)
        DispatchQueue.main.async {   self.collorBack(label: self.dayRez23, view: day23)}
        
        let  day24 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez24.text ?? "", day: "24", addSub: mainViewCell)
        day24.leadingAnchor.constraint(equalTo: day2.trailingAnchor, constant: 2).isActive = true
        day24.topAnchor.constraint(equalTo: day21.bottomAnchor, constant: 2).isActive = true
        dayRez24 = labelDownCellDay(text: "", viewAdd: day24)
        DispatchQueue.main.async {  self.collorBack(label: self.dayRez24, view: day24)}
        
        let   day25 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez25.text ?? "", day: "25", addSub: mainViewCell)
        day25.leadingAnchor.constraint(equalTo: day3.trailingAnchor, constant: 2).isActive = true
        day25.topAnchor.constraint(equalTo: day21.bottomAnchor, constant: 2).isActive = true
        dayRez25 = labelDownCellDay(text: "", viewAdd: day25)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez25, view: day25)}
        
        let   day26 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez26.text ?? "", day: "26", addSub: mainViewCell)
        day26.leadingAnchor.constraint(equalTo: day4.trailingAnchor, constant: 2).isActive = true
        day26.topAnchor.constraint(equalTo: day21.bottomAnchor, constant: 2).isActive = true
        dayRez26 = labelDownCellDay(text: "", viewAdd: day26)
        DispatchQueue.main.async {  self.collorBack(label: self.dayRez26, view: day26)}
        
        let   day27 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez27.text ?? "", day: "27", addSub: mainViewCell)
        day27.leadingAnchor.constraint(equalTo: day5.trailingAnchor, constant: 2).isActive = true
        day27.topAnchor.constraint(equalTo: day21.bottomAnchor, constant: 2).isActive = true
        dayRez27 = labelDownCellDay(text: "", viewAdd: day27)
        DispatchQueue.main.async {  self.collorBack(label: self.dayRez27, view: day27)}
        
        let day28 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez28.text ?? "", day: "28", addSub: mainViewCell)
        day28.leadingAnchor.constraint(equalTo: day6.trailingAnchor, constant: 2).isActive = true
        day28.topAnchor.constraint(equalTo: day21.bottomAnchor, constant: 2).isActive = true
        dayRez28 = labelDownCellDay(text: "", viewAdd: day28)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez28, view: day28) }
        
        // неделя 5
        let   day29 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez29.text ?? "", day: "29", addSub: mainViewCell)
        day29.leadingAnchor.constraint(equalTo: mainViewCell.leadingAnchor, constant: 5).isActive = true
        day29.topAnchor.constraint(equalTo: day28.bottomAnchor, constant: 2).isActive = true
        dayRez29 = labelDownCellDay(text: "", viewAdd: day29)
        DispatchQueue.main.async {  self.collorBack(label: self.dayRez29, view: day29)}
        
        let   day30 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez30.text ?? "", day: "30", addSub: mainViewCell)
        day30.leadingAnchor.constraint(equalTo: day29.trailingAnchor, constant: 2).isActive = true
        day30.topAnchor.constraint(equalTo: day28.bottomAnchor, constant: 2).isActive = true
        dayRez30 = labelDownCellDay(text: "", viewAdd: day30)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez30, view: day30)}
        
        let  day31 = genericViewDays(sizeX: xSize, sizeY: ySize, rez: dayRez31.text ?? "", day: "31", addSub: mainViewCell)
        day31.leadingAnchor.constraint(equalTo: day30.trailingAnchor, constant: 2).isActive = true
        day31.topAnchor.constraint(equalTo: day28.bottomAnchor, constant: 2).isActive = true
        dayRez31 = labelDownCellDay(text: "", viewAdd: day31)
        DispatchQueue.main.async { self.collorBack(label: self.dayRez31, view: day31)}

        x6 = genericViewRezalt(sizeY: ySize, day: " ИТОГОВЫЙ ДОХОД ЗА МЕСЯЦ:", addSub: mainViewCell)
        x6.topAnchor.constraint(equalTo: day31.bottomAnchor, constant: 3).isActive = true
        x6.leadingAnchor.constraint(equalTo: day29.leadingAnchor, constant: 0).isActive = true
        x6.trailingAnchor.constraint(equalTo: day27.leadingAnchor, constant: -3).isActive = true
      
        x7 = genericViewRezalt(sizeY: ySize, day: "", addSub: mainViewCell)
        x7.topAnchor.constraint(equalTo: day31.bottomAnchor, constant: 3).isActive = true
        x7.leadingAnchor.constraint(equalTo: day26.trailingAnchor, constant: 3).isActive = true
        x7.trailingAnchor.constraint(equalTo: x5.trailingAnchor, constant: 0).isActive = true
        x7.backgroundColor = .systemGreen
        DispatchQueue.main.async {
            self.rezMounth > 0 ? (self.x7.backgroundColor = .systemGreen.withAlphaComponent(0.9)) : (self.x7.backgroundColor = .systemRed.withAlphaComponent(0.9))
            let xlab = self.labelWeek(text: "\( self.rezMounth) $", view: self.x7)
            xlab.textColor = .black
            xlab.font = UIFont.systemFont(ofSize: 20, weight: .heavy)
        }
    }
}

extension CustomCalendar {
    
    func genericViewDays(sizeX: CGFloat, sizeY: CGFloat, rez: String, day: String, addSub: UIView) -> UIView {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        addSub.addSubview(view)
        
        view.widthAnchor.constraint(equalToConstant: sizeX).isActive = true
        view.heightAnchor.constraint(equalToConstant: sizeY).isActive = true
        view.layer.cornerRadius = 4
        
        let topLabel = UILabel()
        topLabel.text = day
        topLabel.textColor = .black.withAlphaComponent(0.4)
        topLabel.numberOfLines = 2
        topLabel.font = .systemFont(ofSize: 13, weight: .medium)
        topLabel.translatesAutoresizingMaskIntoConstraints = false
        topLabel.textAlignment = .center
        view.addSubview(topLabel)
        topLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 2).isActive = true
        topLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 2) .isActive = true
        topLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -2).isActive = true

        return view
    }
    
    func collorBack(label: UILabel, view: UIView) {
        
        if Double(label.text ?? "" ) ?? 0 > 0 {
            
            view.backgroundColor = .systemGreen.withAlphaComponent(0.7)
            
        } else if Double(label.text ?? "") ?? 0 < 0 {
            
            view.backgroundColor = .systemRed.withAlphaComponent(0.7)
            
        } else {
            
            view.backgroundColor = .gray.withAlphaComponent(0.2)
        }
    }
    
    func labelDownCellDay (text: String, viewAdd: UIView) -> UILabel {
        let douwLabel = UILabel()
        douwLabel.text = text
        douwLabel.textColor = .black
        douwLabel.numberOfLines = 2
        douwLabel.font = .systemFont(ofSize: 13, weight: .medium)
        douwLabel.translatesAutoresizingMaskIntoConstraints = false
        douwLabel.textAlignment = .center
        viewAdd.addSubview(douwLabel)
        douwLabel.bottomAnchor.constraint(equalTo: viewAdd.bottomAnchor, constant: -0.4).isActive = true
        douwLabel.leadingAnchor.constraint(equalTo: viewAdd.leadingAnchor, constant: 0.4) .isActive = true
        douwLabel.trailingAnchor.constraint(equalTo: viewAdd.trailingAnchor, constant: -0.4).isActive = true
        return douwLabel
    }
        
    func genericViewDaysTop(sizeX: CGFloat, sizeY: CGFloat, day: String, addSub: UIView) -> UIView {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        addSub.addSubview(view)
        view.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 1).withAlphaComponent(0.6)
        view.widthAnchor.constraint(equalToConstant: sizeX).isActive = true
        view.heightAnchor.constraint(equalToConstant: sizeY).isActive = true
        view.layer.cornerRadius = 4
       return view
    }
    
    func genericViewDaysRight(sizeX: CGFloat, sizeY: CGFloat, day: String, addSub: UIView) -> UIView {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        addSub.addSubview(view)
        view.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 1).withAlphaComponent(0.6)
        view.heightAnchor.constraint(equalToConstant: sizeY).isActive = true
        view.layer.cornerRadius = 4
       return view
    }
    
    func labelWeek(text: String, view: UIView) -> UILabel {
        let topLabel = UILabel()
        topLabel.text = text
        topLabel.textColor = .white
        topLabel.numberOfLines = 2
        topLabel.font = .systemFont(ofSize: 16, weight: .medium)
        topLabel.translatesAutoresizingMaskIntoConstraints = false
        topLabel.textAlignment = .center
        view.addSubview(topLabel)
        topLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 0).isActive = true
        topLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: 0).isActive = true
        topLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0) .isActive = true
        topLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -0).isActive = true
        return topLabel
    }
    
    
    func genericViewRezalt( sizeY: CGFloat, day: String, addSub: UIView) -> UIView {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        addSub.addSubview(view)
        view.backgroundColor = .gray.withAlphaComponent(0.3)
        view.heightAnchor.constraint(equalToConstant: sizeY).isActive = true
        view.layer.cornerRadius = 4
        
        let topLabel = UILabel()
        topLabel.text = day
        topLabel.textColor = .black
        topLabel.numberOfLines = 2
        topLabel.font = .systemFont(ofSize: 16, weight: .medium)
        topLabel.translatesAutoresizingMaskIntoConstraints = false
        topLabel.textAlignment = .center
        view.addSubview(topLabel)
        topLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 0).isActive = true
        topLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: 0).isActive = true
        topLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0) .isActive = true
        topLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -0).isActive = true
        return view
    }
     
}
