//
//  Footer.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 24.10.2024.
//


import Foundation
import UIKit

class makeFooter: BaseViewController {

    let animated = Animated()
    
    var backGroundFooter: UIView!
    var backFooterRound: UIView!
    var centrforTabBar: UIView!
    var iconHome: UIImageView!
    var iconStatistic: UIImageView!
    var iconCalendr: UIImageView!
    var iconRisc: UIImageView!
    var iconList: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    // MARK: - в этой FUNC ВСЕ ЭЛЕМЕНТЫ footer
    func makeFooterFunc() {
        
        makeBackgroundFooter()
        backFooterRoundShape()
        centerRoundTabBar()
        myIconHome()
        myIconStatistic()
     //   labelStatistics()
        myIconCalendar()
    //    labelCalendar()
        myIconRisk()
    //    labelRisk()
        myIconList()
   //     labelList()
    }
    

    // MARK: - НАСТРОЙКА ФОНА ФУТЕРА
     func  makeBackgroundFooter() {
        backGroundFooter = UIView()
        view.addSubview(backGroundFooter)
        
        backGroundFooter.layer.borderWidth = 0.0
        backGroundFooter.layer.borderColor = .init(red: 1, green: 1, blue: 1, alpha: 1)
        backGroundFooter.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 1)
        backGroundFooter.layer.cornerRadius =  20
        
        backGroundFooter.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            backGroundFooter.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: 5),
            backGroundFooter.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0),
            backGroundFooter.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0),
            backGroundFooter.heightAnchor.constraint(equalToConstant: 65)
        ])
    }
    
    // MARK: - НАСТРОЙКА Кружка для фона ФУТЕРА
     func backFooterRoundShape() {
        
        backFooterRound = UIView()
        view.addSubview(backFooterRound)
        
        backFooterRound.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 1)
        backFooterRound.layer.cornerRadius =  35
        
        backFooterRound.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            backFooterRound.heightAnchor.constraint(equalToConstant: 70),
            backFooterRound.widthAnchor.constraint(equalToConstant: 70),
            backFooterRound.topAnchor.constraint(equalTo: backGroundFooter.topAnchor, constant: -15),
            backFooterRound.centerXAnchor.constraint(equalTo: backGroundFooter.centerXAnchor, constant: 0)
        ])
    }
    
    
    // MARK: - круглая зеленая кнопка в центре tabBar
    func centerRoundTabBar() {
        centrforTabBar = UIView()
        view.addSubview(centrforTabBar)
        
        centrforTabBar.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 1)
        centrforTabBar.layer.cornerRadius = 25
        
        centrforTabBar.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            centrforTabBar.heightAnchor.constraint(equalToConstant: 50),
            centrforTabBar.widthAnchor.constraint(equalToConstant: 50),
            centrforTabBar.topAnchor.constraint(equalTo: backGroundFooter.topAnchor, constant: -9),
            centrforTabBar.centerXAnchor.constraint(equalTo: backGroundFooter.centerXAnchor, constant: 0)
        ])
    }
    
    
    // MARK: - иконка дом в центре tabBar
    
     func myIconHome() {
        iconHome = UIImageView()
        view.addSubview(iconHome)
        
         

         
         let myIconName = UIImage(systemName: "list.bullet.clipboard")?.withRenderingMode(.alwaysTemplate)

        iconHome.image = myIconName
         iconHome.tintColor = UIColor.white
         iconHome.backgroundColor = .clear
        iconHome.contentMode = .scaleAspectFit
        
        iconHome.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            iconHome.centerXAnchor.constraint(equalTo: centrforTabBar.centerXAnchor, constant: 0),
            iconHome.centerYAnchor.constraint(equalTo: centrforTabBar.centerYAnchor, constant: 0),
            iconHome.widthAnchor.constraint(equalToConstant: 25),
            iconHome.heightAnchor.constraint(equalToConstant: 25)
        ])
        iconHome.isUserInteractionEnabled = true
         animated.myStandardAnimated(for: iconHome)

        let tapGesturee2 = UITapGestureRecognizer(target: self, action: #selector(tapIconsHome))
        iconHome.addGestureRecognizer(tapGesturee2)
    }
    
    // Обработчик нажатия
    @objc private func tapIconsHome() {
        print("нажата иконка дом")
        iconPressed()
        // Переход на другой экран (push)
        let nextVC = MainTapeViewController()
        navigationController?.pushViewController(nextVC, animated: true)
      
    }
    
    // Анимация при нажатии иконки
    private   func iconPressed()  {
        // Пример анимации
       
        UIView.animate(withDuration: 0.2,
                       animations: {
            // Уменьшаем размер
            
            self.iconHome.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }) { _ in
            
            // Возвращаем к исходному размеру
            UIView.animate(withDuration: 0.2) {
                self.iconHome.transform = CGAffineTransform.identity
            }
        }
        
    }
   
   


    
    // MARK: - иконка METRIC статистика - первая от центра налево отступ влево от центра
    func myIconStatistic() {
        iconStatistic = UIImageView()
        view.addSubview(iconStatistic)
        
        let myIconName = UIImage(systemName: "chart.bar")?.withRenderingMode(.alwaysTemplate)
        iconStatistic.image = myIconName
        iconStatistic.tintColor = UIColor.white
        iconStatistic.isUserInteractionEnabled = true
        iconStatistic.contentMode = .scaleAspectFit
        iconStatistic.layer.cornerRadius = 10
        iconStatistic.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            iconStatistic.centerXAnchor.constraint(equalTo: centrforTabBar.centerXAnchor, constant: -75),
            iconStatistic.centerYAnchor.constraint(equalTo: backGroundFooter.centerYAnchor, constant: -10),
            iconStatistic.widthAnchor.constraint(equalToConstant: 30),
            iconStatistic.heightAnchor.constraint(equalToConstant: 30)
        ])

        let tapStatistic = UITapGestureRecognizer(target: self, action: #selector(tapStatistic))
        iconStatistic.addGestureRecognizer(tapStatistic)
    }
    @objc func tapStatistic(){
        animated.myStandardAnimatedFooter(for: iconStatistic)
        //переход на экран зметки
        let nextStatisticView = RiskViewController() 
        navigationController?.pushViewController(nextStatisticView, animated: true)
        print("нажата статистика")
    }

    
    
    // MARK: - лейбл кнопки -  статистика - первая от центра налево отступ влево от центра
    func labelStatistics() {
        let labelStatistic: UILabel!
        labelStatistic = UILabel()
        view.addSubview(labelStatistic)
        
        labelStatistic.text = "metric"
        labelStatistic.textColor = .white
        labelStatistic.contentMode = .center
        labelStatistic.font = .systemFont(ofSize: 8)
        
        labelStatistic.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            labelStatistic.centerXAnchor.constraint(equalTo: centrforTabBar.centerXAnchor, constant: -75),
            labelStatistic.centerYAnchor.constraint(equalTo: centrforTabBar.centerYAnchor, constant: 21)
        ])
        
    }
    
    
    
    
    
    // MARK: - иконка календарь - отступ от иконки статистика влево
    func myIconCalendar() {
        iconCalendr = UIImageView()
        view.addSubview(iconCalendr)
        
        let myIconName = UIImage(systemName: "calendar")?.withRenderingMode(.alwaysTemplate)
        
        iconCalendr.image = myIconName

        iconCalendr.tintColor = UIColor.white
        iconCalendr.layer.cornerRadius = 10
        iconCalendr.contentMode = .scaleAspectFit
        iconCalendr.isUserInteractionEnabled = true
        iconCalendr.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            iconCalendr.centerXAnchor.constraint(equalTo: iconStatistic.centerXAnchor, constant: -70),
            iconCalendr.centerYAnchor.constraint(equalTo: backGroundFooter.centerYAnchor, constant: -10),
            iconCalendr.widthAnchor.constraint(equalToConstant: 30),
            iconCalendr.heightAnchor.constraint(equalToConstant: 30)
        ])

        let tapCalendar = UITapGestureRecognizer(target: self, action: #selector(tapCalendar))
        iconCalendr.addGestureRecognizer(tapCalendar)
    }
    @objc func tapCalendar(){
        animated.myStandardAnimatedFooter(for: iconCalendr)
        print("нажат календарь")
        let nextForecastView4 = CalendarViewController()
        navigationController?.pushViewController(nextForecastView4, animated: true)
        
    }

    
    // MARK: - лейбл кнопки -  календарь
    func labelCalendar() {
        let labelCalendar: UILabel!
        labelCalendar = UILabel()
        view.addSubview(labelCalendar)
        
        labelCalendar.text = "dyary"
        labelCalendar.textColor = .white
        labelCalendar.contentMode = .center
        labelCalendar.font = .systemFont(ofSize: 8)
        
        labelCalendar.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            labelCalendar.centerXAnchor.constraint(equalTo: iconStatistic.centerXAnchor, constant: -70),
            labelCalendar.centerYAnchor.constraint(equalTo: iconStatistic.centerYAnchor, constant: 18)
        ])
    }
    
    
    // MARK: - иконка риски (доллар) - отступ от центра вправо
    func myIconRisk() {
        iconRisc = UIImageView()
        view.addSubview(iconRisc)
        
        let myIconName = UIImage(systemName: "dollarsign.square")?.withRenderingMode(.alwaysTemplate)
        iconRisc.image = myIconName
        iconRisc.tintColor = UIColor.white
        
        iconRisc.contentMode = .scaleAspectFit
        iconRisc.isUserInteractionEnabled = true
        iconRisc.layer.cornerRadius =   10
        iconRisc.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            iconRisc.centerXAnchor.constraint(equalTo: centrforTabBar.centerXAnchor, constant: +75),
            iconRisc.centerYAnchor.constraint(equalTo: backGroundFooter.centerYAnchor, constant: -10),
            iconRisc.widthAnchor.constraint(equalToConstant: 30),
            iconRisc.heightAnchor.constraint(equalToConstant: 30)
        ])
        let tapDollar = UITapGestureRecognizer(target: self, action: #selector(tapDollar))
        iconRisc.addGestureRecognizer(tapDollar)
    }
    @objc func tapDollar(){
        animated.myStandardAnimatedFooter(for: iconRisc)
        print("нажат доллaр - риск")
        let nextForecastView = ForecastViewController()
        navigationController?.pushViewController(nextForecastView, animated: true)
    }
    
    
    // MARK: - лейбл кнопки -  доллар
    func labelRisk() {
        let labelRisk: UILabel!
        labelRisk = UILabel()
        view.addSubview(labelRisk)
        
        labelRisk.text = "risk"
        labelRisk.textColor = .white
        labelRisk.contentMode = .center
        labelRisk.font = .systemFont(ofSize: 8)
        
        labelRisk.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            labelRisk.centerXAnchor.constraint(equalTo: centrforTabBar.centerXAnchor, constant: +75),
            labelRisk.centerYAnchor.constraint(equalTo: centrforTabBar.centerYAnchor, constant: 21)
        ])
    }
    
    
    // MARK: - иконка лист  отступ от риска вправо
    func myIconList() {
        iconList = UIImageView()
        view.addSubview(iconList)
        
        let myIconName = UIImage(systemName: "list.bullet.rectangle.portrait")?.withRenderingMode(.alwaysTemplate)
        iconList.image = myIconName
        iconList.tintColor = UIColor.white

        iconList.contentMode = .scaleAspectFit
        
        iconList.backgroundColor = UIColor.clear
        iconList.isUserInteractionEnabled = true
        iconList.layer.cornerRadius = 10
        iconList.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            iconList.centerXAnchor.constraint(equalTo: iconRisc.centerXAnchor, constant: +70),
            iconList.centerYAnchor.constraint(equalTo: backGroundFooter.centerYAnchor, constant: -10),
            iconList.widthAnchor.constraint(equalToConstant: 30),
            iconList.heightAnchor.constraint(equalToConstant: 30)
        ])

        let tapList = UITapGestureRecognizer(target: self, action: #selector(tapList))
        iconList.addGestureRecognizer(tapList)
    }
    @objc func tapList(){
        animated.myStandardAnimatedFooter(for: iconList)
        print("нажат лист")
        let nextViewWatchList = WatchListViewController()
        navigationController?.pushViewController(nextViewWatchList, animated: true)
    }

    
    // MARK: - лейбл кнопки - торговый лист
    func labelList() {
        let labelList: UILabel!
        labelList = UILabel()
        view.addSubview(labelList)
        
        labelList.text = "list"
        labelList.textColor = .white
        labelList.contentMode = .center
        labelList.font = .systemFont(ofSize: 8)
        
        labelList.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            labelList.centerXAnchor.constraint(equalTo: iconRisc.centerXAnchor, constant: +70),
            labelList.centerYAnchor.constraint(equalTo: iconRisc.centerYAnchor, constant: 23)
        ])
        
        
        
        
    }
    
  
  
    
    
    
}
                                                
                                                
                           
           
