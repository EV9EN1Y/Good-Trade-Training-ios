//
//  Header.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 24.10.2024.
//

import Foundation
import UIKit

class MakeHeader: BaseViewController, UINavigationControllerDelegate {
    
    private let animated = Animated()
    
    var firstClassInstance: BaseViewController?
    
    // Инициализатор
    init(firstClass: BaseViewController) {
        self.firstClassInstance = firstClass
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func updateMenuHeight(newHeight: CGFloat) {
        firstClassInstance?.setValue(newValue: newHeight) // Устанавливаем новое значение
        print("выполнилась передача значения новой высоты в классе хедера когда был нажат бургер")
    }
    
    private var myTabBackground: UIView! // Храним ссылку на шапку нужно для доступа к отступам от этого вью (эту переменную нужно хранить здесь чтобы у всех функций в это классе был доступ к ней)
    private var imageBurger: UIImageView!
    
    private var menuTapBurger: UIView!
    
    private var shapeAbBurg:  UIView!

    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    // MARK: - в этой FUNC ЭЛЕМЕНТЫ HEADER
    func makeMyHeader() { // эту функцию нужно добавить во вьюконтроллер - появится header c кнопками
        
        makeBackground()
        makeLabel()
        makeLogo()
        makeBurgerMenuLogo()
        
        shapeAboveBurg()
        menuBurger()
        
        swipeDown() // свайп вниз
        
    }
    
    // MARK: - НАСТРОЙКА ФОНА ШАПКИ
    private func makeBackground() {
        myTabBackground = UIView()
        
        view.addSubview(myTabBackground)
        
        myTabBackground.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 1)
        myTabBackground.layer.cornerRadius =  20
        
        myTabBackground.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            myTabBackground.topAnchor.constraint(equalTo: view.topAnchor, constant: 0),
            myTabBackground.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0),
            myTabBackground.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0),
            myTabBackground.heightAnchor.constraint(equalToConstant: 70) // Высота фона
        ])
    }
    
    
    // MARK: - НАСТРОЙКА ОТОБРАЖЕНИЯ ЛЕЙБЛА
    private func makeLabel() {
        let myLabel = UILabel()
        view.addSubview(myLabel)
        
        myLabel.text = "TRADING DIARY"
        myLabel.textAlignment = .center
        myLabel.textColor = UIColor(red: 1, green: 1, blue: 1, alpha: 1)
        if #available(iOS 16.0, *) {
            myLabel.font = UIFont.systemFont(ofSize: 12, weight: .thin, width: .expanded)
        } else {
            // Fallback on earlier versions
        }
        
        myLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            myLabel.bottomAnchor.constraint(equalTo: myTabBackground.bottomAnchor, constant: -5),
            myLabel.centerXAnchor.constraint(equalTo: myTabBackground.centerXAnchor),
            myLabel.widthAnchor.constraint(equalToConstant: 150)
        ])
    }
    
    
    // MARK: - НАСТРОЙКА ОТОБРАЖЕНИЯ ЛОГОТИПА
    private func makeLogo() {
        let imageLogo = UIImageView()
        view.addSubview(imageLogo)
        
        let imageBurgerName = UIImage(named: "logo")
        imageLogo.image = imageBurgerName
        imageLogo.contentMode = .scaleAspectFit
        
        imageLogo.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            imageLogo.bottomAnchor.constraint(equalTo: myTabBackground.bottomAnchor, constant: 0),
            imageLogo.trailingAnchor.constraint(equalTo: myTabBackground.trailingAnchor, constant: -30), // Используйте leadingAnchor
            imageLogo.widthAnchor.constraint(equalToConstant: 45),
            imageLogo.heightAnchor.constraint(equalToConstant: 45)
        ])
    }
    
    
    // MARK: - НАСТРОЙКА ОТОБРАЖЕНИЯ БУРГЕРА
    
    private func makeBurgerMenuLogo() {
        imageBurger = UIImageView() // Инициализируем imageBurger
        
        view.addSubview(imageBurger)
        
        let imageBurgerName = UIImage(named: "burger")
        imageBurger.image = imageBurgerName
        imageBurger.contentMode = .scaleAspectFit
        imageBurger.backgroundColor = .clear
        
        imageBurger.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            imageBurger.bottomAnchor.constraint(equalTo: myTabBackground.bottomAnchor, constant: 0),
            imageBurger.leadingAnchor.constraint(equalTo: myTabBackground.leadingAnchor, constant: 30),
            imageBurger.widthAnchor.constraint(equalToConstant: 40),
            imageBurger.heightAnchor.constraint(equalToConstant: 40)
        ])
        
        // Добавление жеста нажатия
        // Включить возможность взаимодействия
        imageBurger.isUserInteractionEnabled = true
        
        // Добавить жест
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(burgerTapped))
        imageBurger.addGestureRecognizer(tapGesture)
        
    }
    
    
    // MARK: - Обработчик нажатия на бургер
    // Обработчик нажатия
    @objc private func burgerTapped() {
        print("нажат бургер = вызов меню")
        
        
        let newHeight: CGFloat = 900
        updateMenuHeight(newHeight: newHeight)
        
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {    // ЭТОТ БОЖЕСТВЕННЫЙ МЕТОД СПАС МОЮ ЖИЗНЬ, ДЕЛО В ТОМ, ЧТО СПЕРВА НУЖНО ОБНОВИТЬ ВЫСОТУ ВЬЮ, А ПОТОМ УЖЕ ВЗАИМОДЕЙСТВОВАТЬ С ЕЕ ЭЛЕМЕНТАМИ
            
            self.animateBurger()     // анимирует бургер
            self.showShapeForBurg() //над бургером появится шейп
            self.showAnimatedMenu() //покажет всплывающее меню
        }
    }
    
    
    
    // MARK: - анимация для бургера при нажатии на него
    private   func animateBurger()  {
        animated.myStandardAnimated(for: imageBurger)
    }

    // MARK: - шейп прозрачный над бургером (исходное положение слева за вью)
    private func shapeAboveBurg() {
        shapeAbBurg = UIView()
        view.addSubview(shapeAbBurg)
        
        shapeAbBurg.backgroundColor = .clear
        shapeAbBurg.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            shapeAbBurg.bottomAnchor.constraint(equalTo: myTabBackground.bottomAnchor, constant: 0),
            shapeAbBurg.leadingAnchor.constraint(equalTo: myTabBackground.leadingAnchor, constant: -100), //30 было
            shapeAbBurg.widthAnchor.constraint(equalToConstant: 60),
            shapeAbBurg.heightAnchor.constraint(equalToConstant: 50)
        ])
                
        // Добавление жеста нажатия
        // Включить возможность взаимодействия
        shapeAbBurg.isUserInteractionEnabled = true
        
        // Добавить жест
        let tapGesture2 = UITapGestureRecognizer(target: self, action: #selector(burgerTapped2))
        shapeAbBurg.addGestureRecognizer(tapGesture2)
    }
    
    
    // MARK: - Обработчик нажатия на шейп над бургером
    // Обработчик нажатия
    @objc private func burgerTapped2() {
        print("нажат шейп над бургером = спрятать меню")
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.updateMenuHeight(newHeight: 91)
        }
        
        animateBurger()
        hideAnimatedMenu()
        hideShapeForBurg()
        
    }

    
    // MARK: - шейп меню
    private  func menuBurger() {
        menuTapBurger = UIView()
        view.addSubview(menuTapBurger)
        
        menuTapBurger.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 0.9)
        menuTapBurger.layer.cornerRadius = 30
        
        menuTapBurger.translatesAutoresizingMaskIntoConstraints = false
        
        
        NSLayoutConstraint.activate([
            menuTapBurger.topAnchor.constraint(equalTo: myTabBackground.topAnchor, constant: 1000), //850 - скрыт,100 - открыт
            menuTapBurger.leadingAnchor.constraint(equalTo: myTabBackground.leadingAnchor, constant: 7),
            menuTapBurger.trailingAnchor.constraint(equalTo: myTabBackground.trailingAnchor, constant: -7),
            menuTapBurger.heightAnchor.constraint(equalToConstant: 600)
        ])
        
        
        // Добавление жеста нажатия
        // Включить возможность взаимодействия
        menuTapBurger.isUserInteractionEnabled = true
        
        // Добавить жест
        let tapGesturee = UITapGestureRecognizer(target: self, action: #selector(hideMenu))
        menuTapBurger.addGestureRecognizer(tapGesturee)
        
        // MARK: - кнопки внутри + иконки шейпа меню
        appendLabelsOnMenu()
   
    }
    
    
    // MARK: - Обработчик нажатия на шейп выподающего меню
    // Обработчик нажатия
    @objc private func hideMenu() {
        print("нажат шейп меню")
        hideAnimatedMenu()
        hideShapeForBurg()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.updateMenuHeight(newHeight: 91) // делает видимость для нажатий на все вью
        }
    }
    
    
    // MARK: - функция которая анимированно поднимает шейп меню
    private  func showAnimatedMenu() {
        
        
        print("выполнилась анимация поднятия шейпа меню когда был нажат бургер")
        UIView.animate(withDuration: 0.5, // Длительность анимации
                       delay: 0,
                       usingSpringWithDamping: 0.7, // Чем ниже, тем более "пружинистая" анимация
                       initialSpringVelocity: 0.5,  // Начальная скорость анимации
                       
                       options: [], // Дополнительные параметры анимации
                       animations: {
            // Обновляем ограничение для поднятия меню
            self.menuTapBurger.center = CGPoint(x: self.myTabBackground.center.x  ,
                                                y: self.myTabBackground.center.y  + 390 )
            
            
            // Обновляем макетa
            self.view.layoutIfNeeded()
        }) { _ in
            self.menuTapBurger.isUserInteractionEnabled = true
        }
        
        
    }
    
    // MARK: - функция которая анимированно ПРЯЧЕТ шейп меню
    private  func hideAnimatedMenu() {
        print("выполнилась функция спрятать шейп меню")
        UIView.animate(withDuration: 0.6, // Длительность анимации
                       delay: 0,
                       usingSpringWithDamping: 1, // Чем ниже, тем более "пружинистая" анимация
                       initialSpringVelocity: 0.6,  // Начальная скорость анимации
                       
                       options: [], // Дополнительные параметры анимации
                       animations: {
            // Обновляем ограничение для поднятия меню
            self.menuTapBurger.center = CGPoint(x: self.myTabBackground.center.x ,
                                                y: self.myTabBackground.center.y + 1500 )
            // Обновляем макетa
            self.view.layoutIfNeeded()
        }) { _ in
            self.menuTapBurger.isUserInteractionEnabled = false
        }
        
    }
    
    
    // MARK: - функция которая анимированно добавляет шейп прозрачный над бургером - для уборки меню
    private  func showShapeForBurg() {
        
        UIView.animate(withDuration: 0.01,
                       animations: {
            // Обновляем ограничение для поднятия меню
            self.shapeAbBurg.center = CGPoint(x: 60,
                                              y: 50 )
            
            
            // Обновляем макетa
            self.view.layoutIfNeeded()
        }) { _ in
            
        }
    }
    
    // MARK: - функция которая анимированно ПРЯЧЕТ шейп прозрачный над бургером - для уборки меню
    private  func hideShapeForBurg() {
        
        UIView.animate(withDuration: 0.01,
                       animations: {
            // Обновляем ограничение для поднятия меню
            self.shapeAbBurg.center = CGPoint(x: -70 ,
                                              y: -70 )
            // Обновляем макетa
            self.view.layoutIfNeeded()
        }) { _ in
            
        }
    }
    
    
    //MARK: - добавляет кнопки на шейп меню (настройки этих кнопок и их анимации находится в FactoryButtonAnimation)
    private func appendLabelsOnMenu() { 
        
        //лейбл меню
        let labelMenu = UILabel()
        
        labelMenu.text = "TRADING DIARY"
        labelMenu.textAlignment = .center
        labelMenu.textColor = UIColor(red: 1, green: 1, blue: 1, alpha: 1)
        
        labelMenu.font = UIFont.systemFont(ofSize: 25, weight: .thin)
        
        menuTapBurger.addSubview(labelMenu)
        labelMenu.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            labelMenu.topAnchor.constraint(equalTo: menuTapBurger.topAnchor,constant: 10),
            labelMenu.centerXAnchor.constraint(equalTo: menuTapBurger.centerXAnchor, constant: 0),
            labelMenu.leadingAnchor.constraint(equalTo: menuTapBurger.leadingAnchor),
            labelMenu.trailingAnchor.constraint(equalTo: menuTapBurger.trailingAnchor)
            
        ])
        
        let settingPozishnMenuLeft: CGFloat = 30 // настройка всем пунктам меню отступ от левой границы
        
        //MARK: КНОПКА ЛЕНТА СДЕЛОК
        let menuLabelTape = FactoryButtonAnimation.createButton(
            text: "    все сделки",
            target: self,
            action: #selector(emptySelector),
            nameImage: "list.bullet.clipboard",
            for: .touchUpInside
        )
        menuTapBurger.addSubview(menuLabelTape)
        
        menuLabelTape.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            menuLabelTape.topAnchor.constraint(equalTo: menuTapBurger.topAnchor,constant: 50),
            menuLabelTape.leadingAnchor.constraint(equalTo: menuTapBurger.leadingAnchor, constant: settingPozishnMenuLeft),
            menuLabelTape.trailingAnchor.constraint(equalTo: menuTapBurger.trailingAnchor)
            
        ])
        let tapTape = UITapGestureRecognizer(target: self, action: #selector(handleTape))
        menuLabelTape.addGestureRecognizer(tapTape)
        
        
        
        
        
        let menuLabelStatistic = FactoryButtonAnimation.createButton(
            text: "  статистика",
            target: self,
            action: #selector(emptySelector), nameImage: "chart.bar",
            for: .touchUpInside
        )
        menuTapBurger.addSubview(menuLabelStatistic)
        menuLabelStatistic.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            menuLabelStatistic.topAnchor.constraint(equalTo: menuLabelTape.bottomAnchor),
            // menuLabelStatistic.centerXAnchor.constraint(equalTo: menuLabelTape.centerXAnchor, constant: 0),
            menuLabelStatistic.leadingAnchor.constraint(equalTo: menuTapBurger.leadingAnchor, constant: settingPozishnMenuLeft),
            menuLabelStatistic.trailingAnchor.constraint(equalTo: menuTapBurger.trailingAnchor)
        ])
        
        let tapTapeStatistic = UITapGestureRecognizer(target: self, action: #selector(tapStatistic))
        menuLabelStatistic.addGestureRecognizer(tapTapeStatistic)
        
        
        
        let menuLabelCalendar = FactoryButtonAnimation.createButton(
            text: "   календарь",
            target: self,
            action: #selector(emptySelector), nameImage: "calendar",
            for: .touchUpInside
        )
        menuTapBurger.addSubview(menuLabelCalendar)
        menuLabelCalendar.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            menuLabelCalendar.topAnchor.constraint(equalTo: menuLabelStatistic.bottomAnchor),
            //    menuLabelCalendar.centerXAnchor.constraint(equalTo: menuLabelStatistic.centerXAnchor, constant: 0),
            menuLabelCalendar.leadingAnchor.constraint(equalTo: menuTapBurger.leadingAnchor, constant: settingPozishnMenuLeft),
            menuLabelCalendar.trailingAnchor.constraint(equalTo: menuTapBurger.trailingAnchor)
        ])
        let tapTapeCalendar = UITapGestureRecognizer(target: self, action: #selector(tapCalendar))
        menuLabelCalendar.addGestureRecognizer(tapTapeCalendar)
        
        
        
        let menuLabelForecast = FactoryButtonAnimation.createButton(
            text: "   прогнозирование",
            target: self,
            action: #selector(emptySelector), nameImage: "dollarsign.square", // "pencil.and.list.clipboard"
            for: .touchUpInside
        )
        menuTapBurger.addSubview(menuLabelForecast)
        menuLabelForecast.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            menuLabelForecast.topAnchor.constraint(equalTo: menuLabelCalendar.bottomAnchor),
            //   menuLabelForecast.centerXAnchor.constraint(equalTo: menuLabelList.centerXAnchor, constant: 0),
            menuLabelForecast.leadingAnchor.constraint(equalTo: menuTapBurger.leadingAnchor, constant: settingPozishnMenuLeft),
            menuLabelForecast.trailingAnchor.constraint(equalTo: menuTapBurger.trailingAnchor)
        ])
        menuLabelForecast.addTarget(self, action: #selector(tapForecast), for: .touchUpInside)
        
        
        //MARK: КНОПКА ТЕЙДИНГ
        let menuLabelTradingView = FactoryButtonAnimation.createButton(
            text: "  TradingView",
            target: self,
            action: #selector(emptySelector), nameImage: "chart.line.uptrend.xyaxis",
            for: .touchUpInside
        )
        menuTapBurger.addSubview(menuLabelTradingView)
        menuLabelTradingView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            menuLabelTradingView.topAnchor.constraint(equalTo: menuLabelForecast.bottomAnchor),
            //   menuLabelTradingView.centerXAnchor.constraint(equalTo: menuLabelForecast.centerXAnchor, constant: 0),
            menuLabelTradingView.leadingAnchor.constraint(equalTo: menuTapBurger.leadingAnchor, constant: settingPozishnMenuLeft),
            menuLabelTradingView.trailingAnchor.constraint(equalTo: menuTapBurger.trailingAnchor)
        ])
        
        let tapTrading = UITapGestureRecognizer(target: self, action: #selector(handleTapTrading))
        menuLabelTradingView.addGestureRecognizer(tapTrading)
        
        
        //MARK: заметки
        let menuLabeNotes = FactoryButtonAnimation.createButton(
            text: "    заметки",
            target: self,
            action: #selector(emptySelector), nameImage: "pencil.and.list.clipboard", //
            for: .touchUpInside
        )
        menuTapBurger.addSubview(menuLabeNotes)
        menuLabeNotes.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            menuLabeNotes.topAnchor.constraint(equalTo: menuLabelTradingView.bottomAnchor),
            //    menuLabeNotes.centerXAnchor.constraint(equalTo: menuLabelTradingView.centerXAnchor, constant: 0),
            menuLabeNotes.leadingAnchor.constraint(equalTo: menuTapBurger.leadingAnchor, constant: settingPozishnMenuLeft),
            menuLabeNotes.trailingAnchor.constraint(equalTo: menuTapBurger.trailingAnchor)
        ])
        let tapNotes = UITapGestureRecognizer(target: self, action: #selector(handleTapNotes))
        menuLabeNotes.addGestureRecognizer(tapNotes)
        
        
        //MARK: торговый лист
        let menuWatchList = FactoryButtonAnimation.createButton(
            text: "    торговый лист",
            target: self,
            action: #selector(emptySelector), nameImage: "list.bullet.rectangle.portrait", //
            for: .touchUpInside
        )
        menuTapBurger.addSubview(menuWatchList)
        menuWatchList.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            menuWatchList.topAnchor.constraint(equalTo: menuLabeNotes.bottomAnchor),
            menuWatchList.leadingAnchor.constraint(equalTo: menuTapBurger.leadingAnchor, constant: settingPozishnMenuLeft),
            menuWatchList.trailingAnchor.constraint(equalTo: menuTapBurger.trailingAnchor)
        ])
        let tapWatchList = UITapGestureRecognizer(target: self, action: #selector(handleTapWatchList))
        menuWatchList.addGestureRecognizer(tapWatchList)
        
        /*
         let menuLabelAllTrade = FactoryButtonAnimation.createButton(
         text: "                 все сделки",
         target: self,
         action: #selector(emptySelector), nameImage: "list.bullet.clipboard",
         for: .touchUpInside
         )
         menuTapBurger.addSubview(menuLabelAllTrade)
         menuLabelAllTrade.translatesAutoresizingMaskIntoConstraints = false
         NSLayoutConstraint.activate([
         menuLabelAllTrade.topAnchor.constraint(equalTo: menuLabeNotes.bottomAnchor),
         //   menuLabelAllTrade.centerXAnchor.constraint(equalTo: menuLabeNotes.centerXAnchor, constant: 0),
         menuLabelAllTrade.leadingAnchor.constraint(equalTo: menuTapBurger.leadingAnchor, constant: settingPozishnMenuLeft),
         menuLabelAllTrade.trailingAnchor.constraint(equalTo: menuTapBurger.trailingAnchor)
         ])
         */
        
        
        
        
        //MARK: = ФУНКЦИЯ - ФАБРИКА ДОБАВЛЕНИЯ ИКОНОК В МЕНЮ (поместил ее в область видимости кнопок - пунктов меню, чтобы не создавать отдельные глобальные экземпляры )
        
        func appendIconOfMenu(iconName: String, imageName: String, topConstraintObjectButton: UIButton) {
            
            let iconName = UIImageView() // Инициализируем imageBurger
            
            menuTapBurger.addSubview(iconName)
            
            let imageName = UIImage(named: imageName)
            iconName.image = imageName
            iconName.contentMode = .scaleAspectFit
            iconName.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                iconName.centerYAnchor.constraint(equalTo: topConstraintObjectButton.centerYAnchor),
                iconName.leadingAnchor.constraint(equalTo: menuTapBurger.leadingAnchor, constant: 30),
            ])
            
            
        }
        
        
        //    appendIconOfMenu(iconName: "tape1", imageName: "home", topConstraintObjectButton: menuLabelTape)
        //     appendIconOfMenu(iconName: "tape2", imageName: "risk", topConstraintObjectButton: menuLabelStatistic)
        //      appendIconOfMenu(iconName: "tape3", imageName: "calendar", topConstraintObjectButton: menuLabelCalendar)
        //       appendIconOfMenu(iconName: "tape4", imageName: "list", topConstraintObjectButton: menuLabelList)
        //      appendIconOfMenu(iconName: "tape5", imageName: "iconStatistic", topConstraintObjectButton: menuLabelForecast)
        //       appendIconOfMenu(iconName: "tape6", imageName: "home", topConstraintObjectButton: menuLabelTradingView)
        //       appendIconOfMenu(iconName: "tape7", imageName: "list", topConstraintObjectButton: menuLabeNotes)
        //       appendIconOfMenu(iconName: "tape8", imageName: "list", topConstraintObjectButton: menuLabelAllTrade)
        
    } // конец функции добавления пунктов меню + иконки
    
    
    
    
    
    @objc override func emptySelector() {
        // let presenter = CitationPresent()
        // presenter.TapButtonOnCitat()
    }
    
    
    //MARK: ОБРАБОТЧИК - НАЖАТИЕ НА лента сделок В МЕНЮ
    @objc func  handleTape() {
        // Переход на другой экран (push)
        let nextVC1 = MainTapeViewController()
        navigationController?.pushViewController(nextVC1, animated: true)
       
    }
    
    
    //MARK: ОБРАБОТЧИК - НАЖАТИЕ НА TradingView В МЕНЮ
    @objc func handleTapTrading() {
        // Переход на другой экран (push)
        let nextVC = WebTrading_View_ViewController()
        navigationController?.pushViewController(nextVC, animated: true)
    }
    
    //MARK: ОБРАБОТЧИК НАЖАТИЯ НА ЗАМЕТКИ
    @objc func handleTapNotes() {
        //переход на экран зметки
        let nextViewC = AllNotesViewController()
        navigationController?.pushViewController(nextViewC, animated: true)
    }
    
    //MARK: ОБРАБОТЧИК НАЖАТИЯ НА СТАТИСТИКА
    @objc func tapStatistic() {
        //переход на экран зметки
        let nextVievvC = RiskViewController()
        navigationController?.pushViewController(nextVievvC, animated: true)
    }
    
    //MARK: ОБРАБОТЧИК НАЖАТИЯ НА прогнозирование
    @objc func tapForecast() {
        //переход на экран прогнозирование
        let nextVCForecastView = ForecastViewController()
        navigationController?.pushViewController(nextVCForecastView, animated: true)
    }
    
    //MARK: ОБРАБОТЧИК НАЖАТИЯ НА ТОРГОВЫЙ ЛИСТ
    @objc func handleTapWatchList() {
        //переход на экран торговый лист
        let nextVCForecastView = WatchListViewController()
        navigationController?.pushViewController(nextVCForecastView, animated: true)
    }
    
    //MARK: ОБРАБОТЧИК НАЖАТИЯ НА Календарь
    @objc func tapCalendar() {
        let nextForecastView4 = CalendarViewController()
        navigationController?.pushViewController(nextForecastView4, animated: true)
    }
    
}



extension MakeHeader {
    
    func swipeDown() {
        let swipeGesture = UISwipeGestureRecognizer(target: self, action: #selector(hideMenuTape))
        swipeGesture.direction = .down
        view.addGestureRecognizer(swipeGesture)
    }
 
    @objc func hideMenuTape(_ gesture: UISwipeGestureRecognizer) {
        print("Свайп вниз распознан")
         burgerTapped2()
            menuBurger() // обновил, иначе залипают кнопки
        }
 
}
