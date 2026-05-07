//
//  StatisticsViewController.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 22.10.2024.
//
import Foundation
import UIKit

final class WatchListViewController: BaseViewController, UINavigationControllerDelegate,  UIScrollViewDelegate {
    
    private let defaults = UserDefaults.standard
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let viewCardOne = UIView()
    
    private let factoryLabel = FactoryLabel()
    private let factoryUITextView = FactoryUITextView()
    private let animated = Animated()
    
    private var field11 = UITextView()
    private var field12 = UILabel()
    private var field13 = UITextView()
    private var labell1 = UILabel()
    
    private var field21 = UITextView()
    private var field22 = UILabel()
    private var field23 = UITextView()
    private var labell2 = UILabel()
    
    private var field31 = UITextView()
    private var field32 = UILabel()
    private var field33 = UITextView()
    private var labell3 = UILabel()
    
    private var field41 = UITextView()
    private var field42 = UILabel()
    private var field43 = UITextView()
    private var labell4 = UILabel()
    
    private var field51 = UITextView()
    private var field52 = UILabel()
    private var field53 = UITextView()
    private var labell5 = UILabel()
    
    private var field61 = UITextView()
    private var field62 = UILabel()
    private var field63 = UITextView()
    private var labell6 = UILabel()
    
    private var field71 = UITextView()
    private var field72 = UILabel()
    private var field73 = UITextView()
    private var labell7 = UILabel()
    
    private var field81 = UITextView()
    private var field82 = UILabel()
    private var field83 = UITextView()
    private var labell8 = UILabel()
    
    private var field91 = UITextView()
    private var field92 = UILabel()
    private var field93 = UITextView()
    private var labell9 = UILabel()
    
    private var field101 = UITextView()
    private var field102 = UILabel()
    private var field103 = UITextView()
    private var labell10 = UILabel()
    
    private var field111 = UITextView()
    private var field112 = UILabel()
    private var field113 = UITextView()
    private var labell11 = UILabel()
    
    private var field121 = UITextView()
    private var field122 = UILabel()
    private var field123 = UITextView()
    private var labell12 = UILabel()
    
    private var field131 = UITextView()
    private var field132 = UILabel()
    private var field133 = UITextView()
    private var labell13 = UILabel()
    
    private var field141 = UITextView()
    private var field142 = UILabel()
    private var field143 = UITextView()
    private var labell14 = UILabel()
    
    private var field151 = UITextView()
    private var field152 = UILabel()
    private var field153 = UITextView()
    private var labell15 = UILabel()
    
    private var field161 = UITextView()
    private var field162 = UILabel()
    private var field163 = UITextView()
    private var labell16 = UILabel()
    
    private var valueChange = 1
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = UIColor(red: 57/255, green: 62/266, blue: 70/255, alpha: 1)
        
        hideKeyBoard()
        swipeRight()
        
        settingAllObject()
        appendHeader()
        appendFooter()
        
        infoCentr()
        
        loadTextDefaults()
        setCollorLabelShortLongLoad()
    }
    
  
    
    private func settingAllObject(){
        scrollAndContentView()
        contentHead()
        
    }
    
    
    //действие при скролле убрать клавиатуру
    internal func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let scrollOffsetY = scrollView.contentOffset.y
        if scrollOffsetY < -30 {
            UIView.animate(withDuration: 0.6 ) {
                self.view.endEditing(true)
            }
        }
    }
    
    //получаю инфу о положении клавиатуры
    private func infoCentr() {
        NotificationCenter.default.addObserver(self, selector: #selector(watchkeyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(watchkeyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
        
    }
    
    deinit { NotificationCenter.default.removeObserver(self) } // удаляю наблюдателя за клавой
    
    // действие при открытии клавиатуры
    @objc func watchkeyboardWillShow(notification: NSNotification) {
        print("Клавиатура открыта где нужно ура")
        if let userInfo = notification.userInfo,
           let keyboardFrame = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue {
            
            let keyboardHeight = keyboardFrame.cgRectValue.height
            UIView.animate(withDuration: 0.3) {
                self.scrollView.contentInset.bottom = keyboardHeight + 50
                self.scrollView.verticalScrollIndicatorInsets.top = keyboardHeight + 50
            }
        }
    }
    // действие при закрытии клавиатуры
    @objc func watchkeyboardWillHide(notification: NSNotification) {
        print("Клавиатура ЗАКРЫТА где нужно ура")
        self.scrollView.contentInset.bottom = 0
        self.scrollView.verticalScrollIndicatorInsets.top = 0
    }
    
    
    private func scrollAndContentView() {
        view.addSubview(scrollView)
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.backgroundColor = .clear
        scrollView.topAnchor.constraint(equalTo: view.topAnchor, constant: 155).isActive = true
        scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -65).isActive = true
        scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0).isActive = true
        scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0).isActive = true
        scrollView.alwaysBounceVertical = true
        scrollView.delegate = self
        
        scrollView.addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false
        contentView.backgroundColor = .clear
        contentView.topAnchor.constraint(equalTo: scrollView.topAnchor).isActive = true
        contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: 0).isActive = true
        contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor).isActive = true
        contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor).isActive = true
        contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor).isActive = true
        contentView.heightAnchor.constraint(equalToConstant: 850).isActive = true
    }
    
    //MARK: ШАПКА
    private func contentHead(){
        //фоновая карточка 1
        contentView.addSubview(viewCardOne)
        viewCardOne.translatesAutoresizingMaskIntoConstraints = false
        viewCardOne.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 0.2)
        viewCardOne.layer.cornerRadius = 15
        viewCardOne.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 0).isActive = true
        viewCardOne.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 4).isActive = true
        viewCardOne.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -4).isActive = true
        viewCardOne.heightAnchor.constraint(equalToConstant: 835).isActive = true
        
        //лейбл топ
        let topLabel = factoryLabel.fabricLabelForStatistiks(addSubview: view)
        topLabel.text = "ТОРГОВЫЙ ЛИСТ"
        topLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 75).isActive = true
        topLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        
        
        //лейбл пункт 1
        let headerPoint1 = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: view)
        headerPoint1.text = "ТИКЕР"
        headerPoint1.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 1)
        headerPoint1.layer.cornerRadius = 5
        headerPoint1.layer.masksToBounds = true
        headerPoint1.textAlignment = .center
        headerPoint1.topAnchor.constraint(equalTo: topLabel.bottomAnchor, constant: 10).isActive = true
        headerPoint1.leadingAnchor.constraint(equalTo: viewCardOne.leadingAnchor, constant: 0).isActive = true
        headerPoint1.widthAnchor.constraint(equalToConstant: 80).isActive = true
        headerPoint1.heightAnchor.constraint(equalToConstant: 40).isActive = true
        
        //лейбл пункт 2
        let headerPoint2 = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: view)
        headerPoint2.text = "↑ ↓"
        headerPoint2.textAlignment = .center
        headerPoint2.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 1)
        headerPoint2.layer.cornerRadius = 5
        headerPoint2.layer.masksToBounds = true
        headerPoint2.topAnchor.constraint(equalTo: topLabel.bottomAnchor, constant: 10).isActive = true
        headerPoint2.leadingAnchor.constraint(equalTo: headerPoint1.trailingAnchor, constant: 5).isActive = true
        headerPoint2.widthAnchor.constraint(equalToConstant: 70).isActive = true
        headerPoint2.heightAnchor.constraint(equalToConstant: 40).isActive = true
        
        
        //лейбл пункт 3
        let headerPoint3 = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: view)
        headerPoint3.text = "ОПИСАНИЕ"
        headerPoint3.textAlignment = .center
        headerPoint3.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 1)
        headerPoint3.layer.cornerRadius = 5
        headerPoint3.layer.masksToBounds = true
        headerPoint3.topAnchor.constraint(equalTo: topLabel.bottomAnchor, constant: 10).isActive = true
        headerPoint3.leadingAnchor.constraint(equalTo: headerPoint2.trailingAnchor, constant: 5).isActive = true
        headerPoint3.trailingAnchor.constraint(equalTo: viewCardOne.trailingAnchor, constant: 0).isActive = true
        headerPoint3.heightAnchor.constraint(equalToConstant: 40).isActive = true
        
        //линия 1
        let viewLine1 = UIView()
        viewLine1.translatesAutoresizingMaskIntoConstraints = false
        viewCardOne.addSubview(viewLine1)
        viewLine1.backgroundColor = .white.withAlphaComponent(0.8)
        viewLine1.layer.cornerRadius = 0.5
        viewLine1.widthAnchor.constraint(equalToConstant: 1).isActive = true
        viewLine1.leadingAnchor.constraint(equalTo: headerPoint1.trailingAnchor, constant: 2.45).isActive = true
        viewLine1.topAnchor.constraint(equalTo: viewCardOne.topAnchor, constant: 0).isActive = true
        viewLine1.bottomAnchor.constraint(equalTo: viewCardOne.bottomAnchor, constant: 0).isActive = true
        
        //линия 2
        let viewLine2 = UIView()
        viewLine2.translatesAutoresizingMaskIntoConstraints = false
        viewCardOne.addSubview(viewLine2)
        viewLine2.backgroundColor = .white.withAlphaComponent(0.8)
        viewLine2.layer.cornerRadius = 0.5
        viewLine2.widthAnchor.constraint(equalToConstant: 1).isActive = true
        viewLine2.leadingAnchor.constraint(equalTo: headerPoint2.trailingAnchor, constant: 2.45).isActive = true
        viewLine2.topAnchor.constraint(equalTo: viewCardOne.topAnchor).isActive = true
        viewLine2.bottomAnchor.constraint(equalTo: viewCardOne.bottomAnchor).isActive = true
        
        //MARK: функия создает три текст филд поля для таблицы
         func textViewTree(text1: inout UITextView, text2: inout UILabel, text3: inout UITextView, text4: inout UILabel, topConsr: UIView, value: CGFloat, methodLongShort: Selector, myMethod2: Selector) {
            text1 = factoryUITextView.fabricTextFieldForWatchList(addSubview: viewCardOne)
            text1.leadingAnchor.constraint(equalTo: viewCardOne.leadingAnchor, constant: 5).isActive = true
            text1.trailingAnchor.constraint(equalTo: viewLine1.leadingAnchor, constant: -2).isActive = true
            text1.topAnchor.constraint(equalTo: topConsr.topAnchor, constant: value).isActive = true
            text1.isScrollEnabled = true
             text1.heightAnchor.constraint(equalToConstant: 45).isActive = true

            text2 = factoryLabel.fabricLabelForCellMain(addSubview: viewCardOne)
            text2.leadingAnchor.constraint(equalTo: viewLine1.trailingAnchor, constant: 2).isActive = true
            text2.trailingAnchor.constraint(equalTo: viewLine2.leadingAnchor, constant: -2).isActive = true
            text2.topAnchor.constraint(equalTo: topConsr.topAnchor, constant: value).isActive = true
         //   text2.bottomAnchor.constraint(equalTo: text1.bottomAnchor).isActive = true
            text2.backgroundColor = .systemYellow.withAlphaComponent(0.8)
            text2.text = "↑ ↓"
            text2.font = .systemFont(ofSize: 18)
            text2.isUserInteractionEnabled = true
            text2.addGestureRecognizer(UITapGestureRecognizer(target: self, action: methodLongShort))
             text2.heightAnchor.constraint(equalToConstant: 45).isActive = true
            
            text3 = factoryUITextView.fabricTextFieldForWatchList(addSubview: viewCardOne)
            text3.leadingAnchor.constraint(equalTo: viewLine2.trailingAnchor, constant: 2).isActive = true
            text3.trailingAnchor.constraint(equalTo: viewCardOne.trailingAnchor, constant: -35).isActive = true
            text3.topAnchor.constraint(equalTo: topConsr.topAnchor, constant: value).isActive = true
            text3.isScrollEnabled = true
             text3.heightAnchor.constraint(equalToConstant: 45).isActive = true
            
            text4 = factoryLabel.fabricLabelForCellMain(addSubview: viewCardOne)
            text4.leadingAnchor.constraint(equalTo: text3.trailingAnchor, constant: 2).isActive = true
            text4.trailingAnchor.constraint(equalTo: viewCardOne.trailingAnchor, constant: -5).isActive = true
            text4.topAnchor.constraint(equalTo: topConsr.topAnchor, constant: value).isActive = true
         //   text4.bottomAnchor.constraint(equalTo: text3.bottomAnchor).isActive = true
            text4.backgroundColor = .systemRed.withAlphaComponent(0.7)
            text4.text = "X"
            text4.font = .systemFont(ofSize: 24, weight: .light)
            text4.isUserInteractionEnabled = true
            text4.addGestureRecognizer(UITapGestureRecognizer(target: self, action: myMethod2))
             text4.heightAnchor.constraint(equalToConstant: 45).isActive = true
        }
        let topConst: CGFloat = 55
        
        textViewTree(text1: &field11, text2: &field12, text3: &field13, text4: &labell1, topConsr: viewCardOne, value: 7, methodLongShort: #selector(tapLongShort1), myMethod2: #selector(tapCleen1))
        
        textViewTree(text1: &field21, text2: &field22, text3: &field23, text4: &labell2, topConsr: field11,     value: topConst, methodLongShort: #selector(tapLongShort2), myMethod2: #selector(tapCleen2))
        
        textViewTree(text1: &field31, text2: &field32, text3: &field33, text4: &labell3, topConsr: field21,     value: topConst, methodLongShort: #selector(tapLongShort3), myMethod2: #selector(tapCleen3))
        
        textViewTree(text1: &field41, text2: &field42, text3: &field43, text4: &labell4, topConsr: field31,     value: topConst, methodLongShort: #selector(tapLongShort4), myMethod2: #selector(tapCleen4))
        
        textViewTree(text1: &field51, text2: &field52, text3: &field53, text4: &labell5, topConsr: field41,     value: topConst, methodLongShort: #selector(tapLongShort5), myMethod2: #selector(tapCleen5))
        
        textViewTree(text1: &field61, text2: &field62, text3: &field63, text4: &labell6, topConsr: field51,     value: topConst, methodLongShort: #selector(tapLongShort6), myMethod2: #selector(tapCleen6))
        
        textViewTree(text1: &field71, text2: &field72, text3: &field73, text4: &labell7, topConsr: field61,     value: topConst, methodLongShort: #selector(tapLongShort7), myMethod2: #selector(tapCleen7))
        
        textViewTree(text1: &field81, text2: &field82, text3: &field83, text4: &labell8, topConsr: field71,     value: topConst, methodLongShort: #selector(tapLongShort8), myMethod2: #selector(tapCleen8))
        
        textViewTree(text1: &field91, text2: &field92, text3: &field93, text4: &labell9, topConsr: field81,     value: topConst, methodLongShort: #selector(tapLongShort9), myMethod2: #selector(tapCleen9))
        
        textViewTree(text1: &field101, text2: &field102, text3: &field103, text4: &labell10, topConsr: field91,     value: topConst, methodLongShort: #selector(tapLongShort10), myMethod2: #selector(tapCleen10))
        
        textViewTree(text1: &field111, text2: &field112, text3: &field113, text4: &labell11, topConsr: field101,     value: topConst, methodLongShort: #selector(tapLongShort11), myMethod2: #selector(tapCleen11))
        
        textViewTree(text1: &field121, text2: &field122, text3: &field123, text4: &labell12, topConsr: field111,     value: topConst, methodLongShort: #selector(tapLongShort12), myMethod2: #selector(tapCleen12))
        
        textViewTree(text1: &field131, text2: &field132, text3: &field133, text4: &labell13, topConsr: field121,     value: topConst, methodLongShort: #selector(tapLongShort13), myMethod2: #selector(tapCleen13))
        
        textViewTree(text1: &field141, text2: &field142, text3: &field143, text4: &labell14, topConsr: field131,     value: topConst, methodLongShort: #selector(tapLongShort14), myMethod2: #selector(tapCleen14))
        
        textViewTree(text1: &field151, text2: &field152, text3: &field153, text4: &labell15, topConsr: field141,     value: topConst, methodLongShort: #selector(tapLongShort15), myMethod2: #selector(tapCleen15))
    }
    
    //при нажатии на кнопку очистить поля
    private func cleener(text1: UITextView, text2: UITextView){
        text1.text = " "
        text2.text = " "
    }
    // утанавливает цвет фона и текст
    private func shortChangeLong(text: UILabel) {
        if valueChange == 1 {
            text.text = "лонг"
            text.backgroundColor = .systemGreen.withAlphaComponent(0.7)
            valueChange = 0
        } else {
            text.text = "шорт"
            text.backgroundColor = .systemRed.withAlphaComponent(0.7)
            valueChange = 1
        }
    }
    
    //MARK: очистка полей
    @objc func tapCleen1() { cleener(text1: field11, text2: field13) }
    @objc func tapCleen2() { cleener(text1: field21, text2: field23) }
    @objc func tapCleen3() { cleener(text1: field31, text2: field33) }
    @objc func tapCleen4() { cleener(text1: field41, text2: field43) }
    @objc func tapCleen5() { cleener(text1: field51, text2: field53) }
    @objc func tapCleen6() { cleener(text1: field61, text2: field63) }
    @objc func tapCleen7() { cleener(text1: field71, text2: field73) }
    @objc func tapCleen8() { cleener(text1: field81, text2: field83) }
    @objc func tapCleen9() { cleener(text1: field91, text2: field93) }
    @objc func tapCleen10() { cleener(text1: field101, text2: field103) }
    @objc func tapCleen11() { cleener(text1: field111, text2: field113) }
    @objc func tapCleen12() { cleener(text1: field121, text2: field123) }
    @objc func tapCleen13() { cleener(text1: field131, text2: field133) }
    @objc func tapCleen14() { cleener(text1: field141, text2: field143) }
    @objc func tapCleen15() { cleener(text1: field151, text2: field153) }
    
    
    //MARK: замена цвета и текста при нажатии
    @objc func tapLongShort1() { shortChangeLong(text: field12) }
    @objc func tapLongShort2() { shortChangeLong(text: field22) }
    @objc func tapLongShort3() { shortChangeLong(text: field32) }
    @objc func tapLongShort4() { shortChangeLong(text: field42) }
    @objc func tapLongShort5() { shortChangeLong(text: field52) }
    @objc func tapLongShort6() { shortChangeLong(text: field62) }
    @objc func tapLongShort7() { shortChangeLong(text: field72) }
    @objc func tapLongShort8() { shortChangeLong(text: field82) }
    @objc func tapLongShort9() { shortChangeLong(text: field92) }
    @objc func tapLongShort10() { shortChangeLong(text: field102) }
    @objc func tapLongShort11() { shortChangeLong(text: field112) }
    @objc func tapLongShort12() { shortChangeLong(text: field122) }
    @objc func tapLongShort13() { shortChangeLong(text: field132) }
    @objc func tapLongShort14() { shortChangeLong(text: field142) }
    @objc func tapLongShort15() { shortChangeLong(text: field152) }
    
    // сохраняю все данные
    private func saveTextDefaults() {
        defaults.set(field11.text, forKey: "field11")
        defaults.set(field21.text, forKey: "field21")
        defaults.set(field31.text, forKey: "field31")
        defaults.set(field41.text, forKey: "field41")
        defaults.set(field51.text, forKey: "field51")
        defaults.set(field61.text, forKey: "field61")
        defaults.set(field71.text, forKey: "field71")
        defaults.set(field81.text, forKey: "field81")
        defaults.set(field91.text, forKey: "field91")
        defaults.set(field101.text, forKey: "field101")
        defaults.set(field111.text, forKey: "field111")
        defaults.set(field121.text, forKey: "field121")
        defaults.set(field131.text, forKey: "field131")
        defaults.set(field141.text, forKey: "field141")
        defaults.set(field151.text, forKey: "field151")
        
        defaults.set(field13.text, forKey: "field13")
        defaults.set(field23.text, forKey: "field23")
        defaults.set(field33.text, forKey: "field33")
        defaults.set(field43.text, forKey: "field43")
        defaults.set(field53.text, forKey: "field53")
        defaults.set(field63.text, forKey: "field63")
        defaults.set(field73.text, forKey: "field73")
        defaults.set(field83.text, forKey: "field83")
        defaults.set(field93.text, forKey: "field93")
        defaults.set(field103.text, forKey: "field103")
        defaults.set(field113.text, forKey: "field113")
        defaults.set(field123.text, forKey: "field123")
        defaults.set(field133.text, forKey: "field133")
        defaults.set(field143.text, forKey: "field143")
        defaults.set(field153.text, forKey: "field153")
        
        defaults.set(field12.text, forKey: "field12")
        defaults.set(field22.text, forKey: "field22")
        defaults.set(field32.text, forKey: "field32")
        defaults.set(field42.text, forKey: "field42")
        defaults.set(field52.text, forKey: "field52")
        defaults.set(field62.text, forKey: "field62")
        defaults.set(field72.text, forKey: "field72")
        defaults.set(field82.text, forKey: "field82")
        defaults.set(field92.text, forKey: "field92")
        defaults.set(field102.text, forKey: "field102")
        defaults.set(field112.text, forKey: "field112")
        defaults.set(field122.text, forKey: "field122")
        defaults.set(field132.text, forKey: "field132")
        defaults.set(field142.text, forKey: "field142")
        defaults.set(field152.text, forKey: "field152")
   
        
    }
    
    // выгружаю все данные
    private func loadTextDefaults() {
        field11.text =  defaults.string(forKey: "field11")
        field21.text =  defaults.string(forKey: "field21")
        field31.text =  defaults.string(forKey: "field31")
        field41.text =  defaults.string(forKey: "field41")
        field51.text =  defaults.string(forKey: "field51")
        field61.text =  defaults.string(forKey: "field61")
        field71.text =  defaults.string(forKey: "field71")
        field81.text =  defaults.string(forKey: "field81")
        field91.text =  defaults.string(forKey: "field91")
        field101.text =  defaults.string(forKey: "field101")
        field111.text =  defaults.string(forKey: "field111")
        field121.text =  defaults.string(forKey: "field121")
        field131.text =  defaults.string(forKey: "field131")
        field141.text =  defaults.string(forKey: "field141")
        field151.text =  defaults.string(forKey: "field151")
        
        field13.text =  defaults.string(forKey: "field13")
        field23.text =  defaults.string(forKey: "field23")
        field33.text =  defaults.string(forKey: "field33")
        field43.text =  defaults.string(forKey: "field43")
        field53.text =  defaults.string(forKey: "field53")
        field63.text =  defaults.string(forKey: "field63")
        field73.text =  defaults.string(forKey: "field73")
        field83.text =  defaults.string(forKey: "field83")
        field93.text =  defaults.string(forKey: "field93")
        field103.text =  defaults.string(forKey: "field103")
        field113.text =  defaults.string(forKey: "field113")
        field123.text =  defaults.string(forKey: "field123")
        field133.text =  defaults.string(forKey: "field133")
        field143.text =  defaults.string(forKey: "field143")
        field153.text =  defaults.string(forKey: "field153")
        
        defaults.string(forKey: "field12")  == nil ? (field12.text  = "↑ ↓" ) : (field12.text  = defaults.string(forKey: "field12") )
        defaults.string(forKey: "field22")  == nil ? (field22.text  = "↑ ↓" ) : (field22.text  = defaults.string(forKey: "field22") )
        defaults.string(forKey: "field32")  == nil ? (field32.text  =  "↑ ↓") : (field32.text  = defaults.string(forKey: "field32") )
        defaults.string(forKey: "field42")  == nil ? (field42.text  =  "↑ ↓") : (field42.text  = defaults.string(forKey: "field42") )
        defaults.string(forKey: "field52")  == nil ? (field52.text  =  "↑ ↓") : (field52.text  = defaults.string(forKey: "field52") )
        defaults.string(forKey: "field62")  == nil ? (field62.text  =  "↑ ↓") : (field62.text  = defaults.string(forKey: "field62") )
        defaults.string(forKey: "field72")  == nil ? (field72.text  =  "↑ ↓") : (field72.text  = defaults.string(forKey: "field72") )
        defaults.string(forKey: "field82")  == nil ? (field82.text  =  "↑ ↓") : (field82.text  = defaults.string(forKey: "field82") )
        defaults.string(forKey: "field92")  == nil ? (field92.text  =  "↑ ↓") : (field92.text  = defaults.string(forKey: "field92") )
        defaults.string(forKey: "field102") == nil ? (field102.text =  "↑ ↓") : (field102.text = defaults.string(forKey: "field102") )
        defaults.string(forKey: "field112") == nil ? (field112.text =  "↑ ↓") : (field112.text = defaults.string(forKey: "field112") )
        defaults.string(forKey: "field122") == nil ? (field122.text =  "↑ ↓") : (field122.text = defaults.string(forKey: "field122") )
        defaults.string(forKey: "field132") == nil ? (field132.text =  "↑ ↓") : (field132.text = defaults.string(forKey: "field132") )
        defaults.string(forKey: "field142") == nil ? (field142.text =  "↑ ↓") : (field142.text = defaults.string(forKey: "field142") )
        defaults.string(forKey: "field152") == nil ? (field152.text =  "↑ ↓") : (field152.text = defaults.string(forKey: "field152") )
    }

    // утанавливает цвет фона и текст
    private func shortChangeLongLoad(text: UILabel) {
        if text.text == "лонг" {
            text.backgroundColor = .systemGreen.withAlphaComponent(0.7)
        } else if text.text == "шорт" {
            text.backgroundColor = .systemRed.withAlphaComponent(0.7)
        } else {
            text.backgroundColor = .systemYellow.withAlphaComponent(0.7)
        }
    }
    
    // после того как достал из памяти - устанавливаю цвет фона и текст
    private func setCollorLabelShortLongLoad() {
        shortChangeLongLoad(text: field12)
        shortChangeLongLoad(text: field22)
        shortChangeLongLoad(text: field32)
        shortChangeLongLoad(text: field42)
        shortChangeLongLoad(text: field52)
        shortChangeLongLoad(text: field62)
        shortChangeLongLoad(text: field72)
        shortChangeLongLoad(text: field82)
        shortChangeLongLoad(text: field92)
        shortChangeLongLoad(text: field102)
        shortChangeLongLoad(text: field112)
        shortChangeLongLoad(text: field122)
        shortChangeLongLoad(text: field132)
        shortChangeLongLoad(text: field142)
        shortChangeLongLoad(text: field152)
    }


    // MARK:  для авто увеличения высоты текст вью полей
//    internal func textViewDidChange(_ textView: UITextView) {
//        // Изменяем высоту UITextView в зависимости от содержимого
//        let size = textView.sizeThatFits(CGSize(width: textView.frame.width, height: CGFloat.greatestFiniteMagnitude))
//        textView.constraints.forEach { constraint in
//            if constraint.firstAttribute == .height {
//                constraint.constant = size.height
//            }
//        }
//    }
    
    // MARK: - жест для скрытия клавиатуры при нажатии на любое место экрана
    private func hideKeyBoard() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)  // это все для жеста - убрать клавиатуру
    }
    
    
    @objc func hideKeyboard() { // функция убирает клавиатуру при нажатии на экран в любом месте
        view.endEditing(true)
        
        // функция созранения всех данных в defaults
        saveTextDefaults()
    }
    
    
    
    // MARK: - жест СВАЙП ВПРАВО от левого края
    private func swipeRight() {
        let tapGesture2 = UISwipeGestureRecognizer(target: self, action: #selector(swipeLeftFunc))
        tapGesture2.direction = .right
        tapGesture2.cancelsTouchesInView = false
        self.view.addGestureRecognizer(tapGesture2)
    }
    @objc func swipeLeftFunc(_ gesture: UISwipeGestureRecognizer) {
        let location = gesture.location(in: view)
        if location.x < 80 {
            self.navigationController?.popViewController(animated:  true) // выход на предыдущ экран
            saveTextDefaults() // сохраняю данные полей
        }
    }
    
    
    private func upTextForKeyboard(){
        //MARK: для поднятия ленты текст поля от клавиатуры
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        //MARK: для опускания ленты текст поля от клавиатуры
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    
    //MARK: поднятие ленты после открытия клавиатуры
    @objc func keyboardWillShow(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let keyboardSize = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue else { return }
        
        let keyboardFrame = keyboardSize.cgRectValue
        let keyboardHeight = keyboardFrame.height
        
        UIView.animate(withDuration: 0.3) {
            print("проверк поднял клавиатуру \(keyboardHeight)")
            self.scrollView.contentInset.bottom = keyboardHeight + 50
            self.scrollView.verticalScrollIndicatorInsets.top = keyboardHeight + 50
        }
    }
    
    
    //MARK: возврат ленты после скрытия клавиатуры
    @objc func keyboardWillHide(_ notification: Notification) {
        UIView.animate(withDuration: 0.3) {
            print("проверк убрал клавиатуру ")
            self.scrollView.contentInset.bottom = 0
            self.scrollView.verticalScrollIndicatorInsets.top = 0
            
        }
    }
    
    
}
