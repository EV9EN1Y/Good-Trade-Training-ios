//
//  ForecastViewController.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 22.10.2024.
//

import UIKit

final class ForecastViewController: BaseViewController, UIScrollViewDelegate, UINavigationControllerDelegate {

    private let factoryButtonAnimation = FactoryButtonAnimation()
    private let factoryLabel = FactoryLabel()
    private let factoryTextField = ForTextField()
    private var allDataTradeStatistics = AllDataTradeStatistics()
    private let animated = Animated()
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private var resultSummDepozit = UILabel()
    private var resultDepoLabel = UILabel()
    
    private var textDay = UITextField()
    private var textDepo = UITextField()
    
    private var procentValue = UITextField()
    private var countDealValue = UITextField()
    private var cauntDayValue = UITextField()
    private var volumeDepoz = UITextField()
    
    private var resultDepoLabel2 = UILabel()
    private var resultSummDepozit2 = UILabel()
    
    private let viewLineOne = UIView()
    private let viewLineTwo = UIView()
    
    let viewCardOne = UIView()
    let viewCardTwo = UIView()
    let viewCardTree = UIView()
    let viewCardFour = UIView()
    
    
    private var lineChart1 = UIView()
    private var lineChart2 = UIView()
    private var lineChart3 = UIView()
    private var lineChart4 = UIView()
    private var lineChart5 = UIView()
    private var lineChart6 = UIView()
    private var lineChart7 = UIView()
    private var lineChart8 = UIView()
    private var lineChart9 = UIView()
    private var lineChart10 = UIView()
    private var lineChart11 = UIView()
    private var lineChart12 = UIView()
    private var lineChart13 = UIView()
    private var lineChart14 = UIView()
    private var lineChart15 = UIView()
    private var lineChart16 = UIView()
    private var lineChart17 = UIView()
    private var lineChart18 = UIView()
    private var lineChart19 = UIView()
    private var lineChart20 = UIView()
    private var lineChart21 = UIView()
    private var lineChart22 = UIView()
    private var lineChart23 = UIView()
    private var lineChart24 = UIView()
    private var lineChart25 = UIView()
    private var lineChart26 = UIView()
    private var lineChart27 = UIView()
    private var lineChart28 = UIView()
  
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        swipeRight()
        view.backgroundColor = UIColor(red: 57/255, green: 62/266, blue: 70/255, alpha: 1)
        setupAllView()
        appendHeader()
        appendFooter()
        
        
       
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

       let expLoss = NSDecimalNumber(decimal: allDataTradeStatistics.mathExpectatfionProfit()).doubleValue

       let expProf = NSDecimalNumber(decimal: allDataTradeStatistics.mathExpectatfionLoss()).doubleValue
        
        let countNew0: [Double] = [abs(expProf), abs(expLoss)]
        
        let rezSize = allDataTradeStatistics.dinamicSizeChartsMax(viewWidth: 350, charts: countNew0)
        
        animatedLineChart(viewObject: viewLineOne, size: rezSize[1])
        animatedLineChart(viewObject: viewLineTwo, size: rezSize[0])
    }
   
    private func setupAllView()  {
        scrollAndContentView()
        contentCardOne()
        contentCardTwo()
        contentCardTree()
        hideKeyBoard()
        contentCardFour()
        
        calculateCardTwo()
        calculateCardTwo2()
     
    }
    
    

    
    //метод для выполнения методом при отпределенной величине скролла
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let scrollThreshold: CGFloat = 900.0
        if scrollView.contentOffset.y >= scrollThreshold {
            
            let count = allDataTradeStatistics.countMistakes()
         
            var countNew: [Double] = []
        
            for i in count {
                if i == 0 {
                    countNew.append(0.1)
                } else {
                    countNew.append(Double(i))
                }
            }
            
            let size = allDataTradeStatistics.dinamicSizeChartsMax(viewWidth: 350, charts: countNew)
            let withDuration = 1.5
            self.animated.animatedLineChart2(viewObject: self.lineChart1, size: size[0], mainView: view, withDuration: withDuration) {
                self.animated.animatedLineChart2(viewObject: self.lineChart2, size: size[1], mainView: self.view, withDuration: withDuration) {
                    self.animated.animatedLineChart2(viewObject: self.lineChart3, size: size[2], mainView: self.view, withDuration: withDuration) {
                        self.animated.animatedLineChart2(viewObject: self.lineChart4, size: size[3], mainView: self.view, withDuration: withDuration) {
                            self.animated.animatedLineChart2(viewObject: self.lineChart5, size: size[4], mainView: self.view, withDuration: withDuration) {
                                self.animated.animatedLineChart2(viewObject: self.lineChart6, size: size[5], mainView: self.view, withDuration: withDuration) {
                                    self.animated.animatedLineChart2(viewObject: self.lineChart7, size: size[6], mainView: self.view, withDuration: withDuration) {
                                        self.animated.animatedLineChart2(viewObject: self.lineChart8, size: size[7], mainView: self.view, withDuration: withDuration) {
                                            self.animated.animatedLineChart2(viewObject: self.lineChart9, size: size[8], mainView: self.view, withDuration: withDuration) {
                                                self.animated.animatedLineChart2(viewObject: self.lineChart10, size: size[9], mainView: self.view, withDuration: withDuration) {
                                                    self.animated.animatedLineChart2(viewObject: self.lineChart11, size: size[10], mainView: self.view, withDuration: withDuration) {
                                                        self.animated.animatedLineChart2(viewObject: self.lineChart12, size: size[11], mainView: self.view, withDuration: withDuration) {
                                                            self.animated.animatedLineChart2(viewObject: self.lineChart13, size: size[12], mainView: self.view, withDuration: withDuration) {
                                                                self.animated.animatedLineChart2(viewObject: self.lineChart14, size: size[13], mainView: self.view, withDuration: withDuration) {
                                                                    self.animated.animatedLineChart2(viewObject: self.lineChart15, size: size[14], mainView: self.view, withDuration: withDuration) {
                                                                        self.animated.animatedLineChart2(viewObject: self.lineChart16, size: size[15], mainView: self.view, withDuration: withDuration) {
                                                                            self.animated.animatedLineChart2(viewObject: self.lineChart17, size: size[16], mainView: self.view, withDuration: withDuration) {
                                                                                self.animated.animatedLineChart2(viewObject: self.lineChart18, size: size[17], mainView: self.view, withDuration: withDuration) {
                                                                                    self.animated.animatedLineChart2(viewObject: self.lineChart19, size: size[18], mainView: self.view, withDuration: withDuration) {
                                                                                        self.animated.animatedLineChart2(viewObject: self.lineChart20, size: size[19], mainView: self.view, withDuration: withDuration) {
                                                                                            self.animated.animatedLineChart2(viewObject: self.lineChart21, size: size[20], mainView: self.view, withDuration: withDuration) {
                                                                                                self.animated.animatedLineChart2(viewObject: self.lineChart22, size: size[21], mainView: self.view, withDuration: withDuration) {
                                                                                                    self.animated.animatedLineChart2(viewObject: self.lineChart23, size: size[22], mainView: self.view, withDuration: withDuration) {
                                                                                                        self.animated.animatedLineChart2(viewObject: self.lineChart24, size: size[23], mainView: self.view, withDuration: withDuration) {
                                                                                                            self.animated.animatedLineChart2(viewObject: self.lineChart25, size: size[24], mainView: self.view, withDuration: withDuration) {
                                                                                                                self.animated.animatedLineChart2(viewObject: self.lineChart26, size: size[25], mainView: self.view, withDuration: withDuration) {
                                                                                                                    self.animated.animatedLineChart2(viewObject: self.lineChart27, size: size[26], mainView: self.view, withDuration: withDuration) {
                                                                                                                        self.animated.animatedLineChart2(viewObject: self.lineChart28, size: size[27], mainView: self.view, withDuration: withDuration) {
                                                                                                                        }}}}}}}}}}}}}}}}}}}}}}}}}}}}}
        //действие при скролле убрать клавиатуру
        let scrollOffsetY = scrollView.contentOffset.y
        if scrollOffsetY < 650 {
            UIView.animate(withDuration: 0.6 ) {
                self.view.endEditing(true)
            }
        }}
  
    
    private func scrollAndContentView() {
        view.addSubview(scrollView)
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.backgroundColor = .clear
        scrollView.topAnchor.constraint(equalTo: view.topAnchor, constant: 70).isActive = true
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
        contentView.heightAnchor.constraint(equalToConstant: 4520).isActive = true
    }
    
    //MARK: карточка 1
    private func contentCardOne(){

        //фоновая карточка 1
        contentView.addSubview(viewCardOne)
        viewCardOne.translatesAutoresizingMaskIntoConstraints = false
        viewCardOne.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 0.2)
        viewCardOne.layer.cornerRadius = 15
        viewCardOne.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10).isActive = true
        viewCardOne.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10).isActive = true
        viewCardOne.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10).isActive = true
        viewCardOne.heightAnchor.constraint(equalToConstant: 435).isActive = true
        
        //лейбл топ
        let topLabel = factoryLabel.fabricLabelForStatistiks(addSubview: viewCardOne)
        topLabel.text = "МАТЕМАТИЧЕСКОЕ ОЖИДАНИЕ"
        topLabel.topAnchor.constraint(equalTo: viewCardOne.topAnchor, constant: 0).isActive = true
        topLabel.centerXAnchor.constraint(equalTo: viewCardOne.centerXAnchor).isActive = true
        
        //лейбл
        let labelUnderTop = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardOne)
        labelUnderTop.text = "На основе ваших фактических результатов"
        labelUnderTop.topAnchor.constraint(equalTo: topLabel.topAnchor, constant: 40).isActive = true
        labelUnderTop.centerXAnchor.constraint(equalTo: viewCardOne.centerXAnchor).isActive = true
     
        
        //формула лейбл
        let formula = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardOne)
        formula.text = " MP = (W * aveW) - (L * aveL) "
        formula.font = .systemFont(ofSize: 25, weight: .regular)
        formula.topAnchor.constraint(equalTo: labelUnderTop.topAnchor, constant: 30).isActive = true
        formula.centerXAnchor.constraint(equalTo: viewCardOne.centerXAnchor).isActive = true
        formula.textAlignment = .center
    
        //ожидаемая прибыльность
        let profitExpectation = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardOne)
        profitExpectation.text = "Ожидание прибыли: " + "\(allDataTradeStatistics.mathExpectatfionProfit()) " + "$"
        profitExpectation.topAnchor.constraint(equalTo: formula.bottomAnchor, constant: 20).isActive = true
        profitExpectation.leadingAnchor.constraint(equalTo: viewCardOne.leadingAnchor, constant: 10).isActive = true
        
        //столбец ожид прибыли
        viewCardOne.addSubview(viewLineOne)
        viewLineOne.backgroundColor = .systemGreen.withAlphaComponent(0.7)
        viewLineOne.layer.cornerRadius = 5
        viewLineOne.translatesAutoresizingMaskIntoConstraints = false
        viewLineOne.heightAnchor.constraint(equalToConstant: 20).isActive = true
        viewLineOne.leadingAnchor.constraint(equalTo: viewCardOne.leadingAnchor, constant: 10).isActive = true
        viewLineOne.widthAnchor.constraint(equalToConstant: 10).isActive = true
        viewLineOne.topAnchor.constraint(equalTo: profitExpectation.bottomAnchor, constant: 0).isActive = true
        
        //ожидаемая убыточность
        let lossExpectation = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardOne)
  //      let mathLoss = allDataTradeStatistics.mathExpectatfionLoss()
        lossExpectation.text = "Ожидание убытка: " + "\(allDataTradeStatistics.mathExpectatfionLoss() ) " + "$"
        lossExpectation.topAnchor.constraint(equalTo: viewLineOne.bottomAnchor, constant: 10).isActive = true
        lossExpectation.leadingAnchor.constraint(equalTo: viewCardOne.leadingAnchor, constant: 10).isActive = true
        
        //столбец ожид убытка
        viewCardOne.addSubview(viewLineTwo)
        viewLineTwo.backgroundColor = .systemRed.withAlphaComponent(0.7)
        viewLineTwo.layer.cornerRadius = 5
        viewLineTwo.translatesAutoresizingMaskIntoConstraints = false
        viewLineTwo.heightAnchor.constraint(equalToConstant: 20).isActive = true
        viewLineTwo.leadingAnchor.constraint(equalTo: viewCardOne.leadingAnchor, constant: 10).isActive = true
        viewLineTwo.widthAnchor.constraint(equalToConstant: 10).isActive = true
        viewLineTwo.topAnchor.constraint(equalTo: lossExpectation.bottomAnchor, constant: 0).isActive = true
        
        //итог мат ожидание
        let resultExpectation = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardOne)
        resultExpectation.text = "Ваше математическое ожидание составляет:"
        resultExpectation.topAnchor.constraint(equalTo: viewLineTwo.bottomAnchor, constant: 15).isActive = true
        resultExpectation.leadingAnchor.constraint(equalTo: viewCardOne.leadingAnchor, constant: 10).isActive = true
        resultExpectation.trailingAnchor.constraint(equalTo: viewCardOne.trailingAnchor, constant: -10).isActive = true
        
        let resultValueMatExpec = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardOne)
        resultValueMatExpec.text =   "\(allDataTradeStatistics.mathExpectation())" + "$"
        resultValueMatExpec.topAnchor.constraint(equalTo: resultExpectation.bottomAnchor, constant: 10).isActive = true
        resultValueMatExpec.centerXAnchor.constraint(equalTo: viewCardOne.centerXAnchor).isActive = true
        resultValueMatExpec.font = .systemFont(ofSize: 30, weight: .black)
        changeCollorIsNumberInString(myUILabel: resultValueMatExpec, fontSize: 30, collor: .systemYellow)
        
        //итог текст мат ожидание
        let resultText = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardOne)
        resultText.numberOfLines = 0
        resultText.text = "Мат ожидание - это средняя ожидаемая прибыль или убыток от сделки, рассчитанная на основе вероятностей различных исходов.\nПоложительное матожидание говрит о\nприбыльности стратегии,\nотрицательное об убыточности. "
        resultText.topAnchor.constraint(equalTo: resultValueMatExpec.bottomAnchor, constant: 10).isActive = true
        resultText.leadingAnchor.constraint(equalTo: viewCardOne.leadingAnchor,constant: 10).isActive = true
        resultText.trailingAnchor.constraint(equalTo: viewCardOne.trailingAnchor, constant: -10).isActive = true
    }
    
    //MARK: карточка 2
    private func contentCardTwo(){
        //фоновая карточка 2
        contentView.addSubview(viewCardTwo)
        viewCardTwo.translatesAutoresizingMaskIntoConstraints = false
        viewCardTwo.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 0.2)
        viewCardTwo.layer.cornerRadius = 15
        viewCardTwo.topAnchor.constraint(equalTo: viewCardOne.bottomAnchor, constant: 50).isActive = true
        viewCardTwo.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10).isActive = true
        viewCardTwo.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10).isActive = true
        viewCardTwo.heightAnchor.constraint(equalToConstant: 690).isActive = true
        
        //лейбл топ
        let topLabel = factoryLabel.fabricLabelForStatistiks(addSubview: viewCardTwo)
        topLabel.text = "ПРОГНОЗИРУЕМАЯ ДОХОДНОСТЬ\nИСПОЛЬЗУЯ МАТ ОЖИДАНИЕ\nИ СЛОЖНЫЙ ПРОЦЕНТ"
        topLabel.topAnchor.constraint(equalTo: viewCardTwo.topAnchor, constant: 0).isActive = true
        
        //ваше мат ожидание
        let mathExpex = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTwo)
        mathExpex.text = "Ваше математическое ожидание в сделке: " + "\(allDataTradeStatistics.mathExpectation())" + "$"
        mathExpex.topAnchor.constraint(equalTo: topLabel.bottomAnchor, constant: 20).isActive = true
        mathExpex.trailingAnchor.constraint(equalTo: viewCardTwo.trailingAnchor, constant: -10).isActive = true
        mathExpex.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
        changeCollorIsNumberInString(myUILabel: mathExpex, fontSize: 20, collor: .systemYellow)
        
        //ваше колличество сделок в сутки
        let countDeal = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTwo)
        countDeal.text = "Ваше колличество сделок в сутки:  " + "\(allDataTradeStatistics.allMidlleDealInDays())" + "$"
        countDeal.trailingAnchor.constraint(equalTo: viewCardTwo.trailingAnchor, constant: -10).isActive = true
        countDeal.topAnchor.constraint(equalTo: mathExpex.bottomAnchor, constant: 20).isActive = true
        countDeal.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
        changeCollorIsNumberInString(myUILabel: countDeal, fontSize: 20, collor: .systemYellow)
        
        //ваше мат ожидание
        let dayExpex = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTwo)
        let dayExpectations = (allDataTradeStatistics.mathExpectation()) * Decimal(allDataTradeStatistics.allMidlleDealInDays())
        dayExpex.text = "Суточное ожидание:  " + "\(dayExpectations)" + "$"
        dayExpex.topAnchor.constraint(equalTo: countDeal.bottomAnchor, constant: 20).isActive = true
        dayExpex.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
        dayExpex.trailingAnchor.constraint(equalTo: viewCardTwo.trailingAnchor, constant: -10).isActive = true
        changeCollorIsNumberInString(myUILabel: dayExpex, fontSize: 20, collor: .systemYellow)
        
        //введите размр вашего депозита
        let sizeDepoLabel = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTwo)
        sizeDepoLabel.text = "Введите размер вашего депозита:"
        sizeDepoLabel.topAnchor.constraint(equalTo: dayExpex.bottomAnchor, constant: 20).isActive = true
        sizeDepoLabel.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
   
        //ввод значения депо
         textDepo = factoryTextField.fabricTextFieldForForecast(addSubview: viewCardTwo)
        textDepo.topAnchor.constraint(equalTo: sizeDepoLabel.bottomAnchor, constant: 5).isActive = true
        textDepo.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
        textDepo.trailingAnchor.constraint(equalTo: viewCardTwo.trailingAnchor, constant: -10).isActive = true
        textDepo.text = "\(allDataTradeStatistics.middleFactualDepozit())"
        
        //текст сложноо процента лейбл
        let countDayLabel = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTwo)
        countDayLabel.text = "Введите число cделок для прогноза:"
        countDayLabel.topAnchor.constraint(equalTo: textDepo.bottomAnchor, constant: 20).isActive = true
        countDayLabel.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
        
        
        //ввод значения числа дней
         textDay = factoryTextField.fabricTextFieldForForecast(addSubview: viewCardTwo)
        textDay.topAnchor.constraint(equalTo: countDayLabel.bottomAnchor, constant: 5).isActive = true
        textDay.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
        textDay.trailingAnchor.constraint(equalTo: viewCardTwo.trailingAnchor, constant: -10).isActive = true
        textDay.text = "1"
                
        //формула сложноо процента лейбл
        let formulaProcent = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTwo)
        formulaProcent.text = "" //" P = M * (F - (Arm * Com))"
        formulaProcent.font = .systemFont(ofSize: 25, weight: .regular)
        formulaProcent.topAnchor.constraint(equalTo: textDay.topAnchor, constant: 50).isActive = true
        formulaProcent.centerXAnchor.constraint(equalTo: viewCardTwo.centerXAnchor).isActive = true
        formulaProcent.textAlignment = .center
        
        //формула сложноо процента лейбл
        let formulaProcent2 = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTwo)
        formulaProcent2.text = ""//" S = Sdo * (1 + P / 100)^n "
        formulaProcent2.font = .systemFont(ofSize: 25, weight: .regular)
        formulaProcent2.topAnchor.constraint(equalTo: formulaProcent.topAnchor, constant: 50).isActive = true
        formulaProcent2.centerXAnchor.constraint(equalTo: viewCardTwo.centerXAnchor).isActive = true
        formulaProcent2.textAlignment = .center
        
        //результаты расчета
        resultDepoLabel = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTwo)
        resultDepoLabel.text = "Ваш процентный суточный доход\nот депозита c учетом комиссий\nи плечей составляет: 0% \n\nЧерез " + "0 " + "дней,\nс учетом реинвестирования прибыли,\nваш счет мог бы составлять: "
        resultDepoLabel.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        resultDepoLabel.topAnchor.constraint(equalTo: formulaProcent2.bottomAnchor, constant: -40).isActive = true
        resultDepoLabel.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
        resultDepoLabel.trailingAnchor.constraint(equalTo: viewCardTwo.trailingAnchor, constant: -10).isActive = true
        resultDepoLabel.numberOfLines = 0
        
        //результаты расчета value
        resultSummDepozit = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTwo)
        resultSummDepozit.text = "+ " + "0.0" + "$"
        resultSummDepozit.font = .systemFont(ofSize: 30, weight: .black)
        resultSummDepozit.topAnchor.constraint(equalTo: resultDepoLabel.bottomAnchor, constant: 10).isActive = true
        resultSummDepozit.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
        resultSummDepozit.trailingAnchor.constraint(equalTo: viewCardTwo.trailingAnchor, constant: -10).isActive = true
        changeCollorIsNumberInString(myUILabel: resultSummDepozit, fontSize: 30, collor: .systemYellow)
        resultSummDepozit.textAlignment = .center
        
    }
    //  расчет ПРОГНОЗИРУЕМАЯ ДОХОДНОСТЬ\nИСПОЛЬЗУЯ МАТ ОЖИДАНИЕ\nИ СЛОЖНЫЙ ПРОЦЕНТ
    private func calculateCardTwo() {
       
        changeCollorIsNumberInString(myUILabel: resultSummDepozit, fontSize: 30, collor: .systemYellow)
        
        let midDepoz = allDataTradeStatistics.middleFactualDepozit()
        
        let countOperation: Double = Double(textDay.text ?? "") ?? 1 // число суток для расчета
        let valueDepo: Double = Double(textDepo.text ?? "") ?? 1    // текущий депозит для расчета
        let dealInday = allDataTradeStatistics.allMidlleDealInDays()   // число сделок в сутки
        
        let countDay = countOperation / Double(dealInday)
        
        let mathExp = (allDataTradeStatistics.mathExpectation())
                
        let calculate = (mathExp / midDepoz ) * 100
        
        let calulateDobl: Double = (Double(truncating: NSDecimalNumber(decimal: calculate)))

        var rezaltSumm = valueDepo * pow(    (1 +  calulateDobl / 100), (countOperation)   )
        
        rezaltSumm = rezaltSumm.rounded() // округлил
        
        let  countDayRound = String(format: "%1.f", countDay)
        
        let convertcalulateDobl =  (calulateDobl * 100).rounded() / 100
 
        resultDepoLabel.text = "Ваш процентный суточный доход\nот депозита c учетом комиссий\nи плечей составляет: \(convertcalulateDobl)% \n\nЧерез " + "\(countDayRound) " + "дней,\nс учетом реинвестирования прибыли,\nваш счет мог бы составлять: "
        resultDepoLabel.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        changeCollorIsNumberInString(myUILabel: resultDepoLabel, fontSize: 25, collor: .systemYellow)
        
        var procent = ((rezaltSumm / valueDepo) * 100) - 100
        procent = (procent * 100).rounded() / 100
        var z = ""
        let x = "+"
        procent > 0 ? (z = x) : ()
        
        resultSummDepozit.text = "+" + "\(rezaltSumm)" + "$\n" + z + "\(procent)" + "%"
        resultSummDepozit.font = UIFont.systemFont(ofSize: 28, weight: .medium)
        changeCollorIsNumberInString(myUILabel: resultSummDepozit, fontSize: 30, collor: .systemYellow)
    }
    
    //MARK: карточка 3
    private func contentCardTree(){
        //фоновая карточка 2
        contentView.addSubview(viewCardTree)
        viewCardTree.translatesAutoresizingMaskIntoConstraints = false
        viewCardTree.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 0.2)
        viewCardTree.layer.cornerRadius = 15
        viewCardTree.topAnchor.constraint(equalTo: viewCardTwo.bottomAnchor, constant: 50).isActive = true
        viewCardTree.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10).isActive = true
        viewCardTree.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10).isActive = true
        viewCardTree.heightAnchor.constraint(equalToConstant: 630).isActive = true
        
        //лейбл топ
        let topLabel = factoryLabel.fabricLabelForStatistiks(addSubview: viewCardTree)
        topLabel.text = "КАЛЬКУЛЯТОР ПРОГНОЗИРОВАНИЯ ДОХОДА ИСПОЛЬЗУЯ СЛОЖНЫЙ ПРОЦЕНТ"
        topLabel.topAnchor.constraint(equalTo: viewCardTree.topAnchor, constant: 0).isActive = true
        
        //введите размр вашего депозита
        let procent = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTree)
        procent.text = "Введите процент дохода в каждой сделке:"
        procent.topAnchor.constraint(equalTo: topLabel.bottomAnchor, constant: 30).isActive = true
        procent.leadingAnchor.constraint(equalTo: viewCardTree.leadingAnchor, constant: 10).isActive = true
       
        //ввод значения депо
         procentValue = factoryTextField.fabricTextFieldForForecast(addSubview: viewCardTree)
        procentValue.topAnchor.constraint(equalTo: procent.bottomAnchor, constant: 5).isActive = true
        procentValue.leadingAnchor.constraint(equalTo: viewCardTree.leadingAnchor, constant: 10).isActive = true
        procentValue.trailingAnchor.constraint(equalTo: viewCardTree.trailingAnchor, constant: -10).isActive = true
        procentValue.text = "1 " + "%"
        
        
        //введите размр вашего депозита
        let countDeal = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTree)
        countDeal.text = "Введите число сделок в сутки:"
        countDeal.topAnchor.constraint(equalTo: procentValue.bottomAnchor, constant: 20).isActive = true
        countDeal.leadingAnchor.constraint(equalTo: viewCardTree.leadingAnchor, constant: 10).isActive = true
        
        //ввод значения депо
         countDealValue = factoryTextField.fabricTextFieldForForecast(addSubview: viewCardTree)
        countDealValue.topAnchor.constraint(equalTo: countDeal.bottomAnchor, constant: 5).isActive = true
        countDealValue.leadingAnchor.constraint(equalTo: viewCardTree.leadingAnchor, constant: 10).isActive = true
        countDealValue.trailingAnchor.constraint(equalTo: viewCardTree.trailingAnchor, constant: -10).isActive = true
        countDealValue.text = "1"
        
        //введите размр вашего депозита
        let cauntDay = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTree)
        cauntDay.text = "Введите число дней:"
        cauntDay.topAnchor.constraint(equalTo: countDealValue.bottomAnchor, constant: 20).isActive = true
        cauntDay.leadingAnchor.constraint(equalTo: viewCardTree.leadingAnchor, constant: 10).isActive = true
        
        //ввод значения депо
         cauntDayValue = factoryTextField.fabricTextFieldForForecast(addSubview: viewCardTree)
        cauntDayValue.topAnchor.constraint(equalTo: cauntDay.bottomAnchor, constant: 5).isActive = true
        cauntDayValue.leadingAnchor.constraint(equalTo: viewCardTree.leadingAnchor, constant: 10).isActive = true
        cauntDayValue.trailingAnchor.constraint(equalTo: viewCardTree.trailingAnchor, constant: -10).isActive = true
        cauntDayValue.text = "1"
        
        //текст сложноо процента лейбл
        let countDayLabel = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTree)
        countDayLabel.text = "Введите размер депозта:"
        countDayLabel.topAnchor.constraint(equalTo: cauntDayValue.bottomAnchor, constant: 20).isActive = true
        countDayLabel.leadingAnchor.constraint(equalTo: viewCardTree.leadingAnchor, constant: 10).isActive = true
        
        
        
        //ввод значения числа дней
         volumeDepoz = factoryTextField.fabricTextFieldForForecast(addSubview: viewCardTree)
        volumeDepoz.topAnchor.constraint(equalTo: countDayLabel.bottomAnchor, constant: 5).isActive = true
        volumeDepoz.leadingAnchor.constraint(equalTo: viewCardTree.leadingAnchor, constant: 10).isActive = true
        volumeDepoz.trailingAnchor.constraint(equalTo: viewCardTree.trailingAnchor, constant: -10).isActive = true
        volumeDepoz.text = "\(allDataTradeStatistics.middleFactualDepozit())"
                
        //формула сложноо процента лейбл
        let formulaProcent = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTree)
        formulaProcent.text = " Sd = Sdo * (1 + P / 100)^n "
        formulaProcent.font = .systemFont(ofSize: 25, weight: .regular)
        formulaProcent.topAnchor.constraint(equalTo: volumeDepoz.topAnchor, constant: 50).isActive = true
        formulaProcent.centerXAnchor.constraint(equalTo: viewCardTree.centerXAnchor).isActive = true
        formulaProcent.textAlignment = .center
        
      
        //результаты расчета
         resultDepoLabel2 = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTree)
        resultDepoLabel2.text = "Через " + "10 " + "дней,\nс учетом реинвестирования прибыли,\nзарабатывая по \(1)% в день\nваш счет мог бы составлять: "
        resultDepoLabel2.topAnchor.constraint(equalTo: formulaProcent.bottomAnchor, constant: 20).isActive = true
        resultDepoLabel2.leadingAnchor.constraint(equalTo: viewCardTree.leadingAnchor, constant: 10).isActive = true
        
        //результаты расчета value
         resultSummDepozit2 = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTree)
        resultSummDepozit2.text = "+ " + "424" + "$"
        resultSummDepozit2.font = .systemFont(ofSize: 30, weight: .black)
        resultSummDepozit2.topAnchor.constraint(equalTo: resultDepoLabel2.bottomAnchor, constant: 10).isActive = true
        resultSummDepozit2.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
        resultSummDepozit2.trailingAnchor.constraint(equalTo: viewCardTwo.trailingAnchor, constant: -10).isActive = true
        changeCollorIsNumberInString(myUILabel: resultSummDepozit2, fontSize: 30, collor: .systemYellow)
        resultSummDepozit2.textAlignment = .center
    }
    
    // расчет ГРУБОЕ ПРОГНОЗИРОВАНИЕ ДОХОДА ИСПОЛЬЗУЯ СЛОЖНЫЙ ПРОЦЕНТ И СТАТИСТИКУ ВСЕХ СДЕЛОК
    private func calculateCardTwo2() {
        
        let proc = Double(procentValue.text ?? "") ?? 1      // % в сделке
        let countDealDay = Double( countDealValue.text ?? "") ?? 1    // число сделок в сутки
        let countDays = Double( cauntDayValue.text ?? "") ?? 1     // число дней
        let sizedepo = Double( volumeDepoz.text ?? "") ?? 1        // размер депо
        let rezProc = proc * countDealDay
        let rezalt = sizedepo * pow((1 + (proc / 100)), (countDealDay * countDays))
        
        resultDepoLabel2.text = "Через " + "\(countDays.rounded()) " + "дней,\nс учетом реинвестирования прибыли,\nзарабатывая по \(rezProc)% в день\nваш счет мог бы составлять: "
        changeCollorIsNumberInString(myUILabel: resultDepoLabel2, fontSize: 20, collor: .systemYellow)
        
        
        var procent = ((rezalt / sizedepo) * 100) - 100
        procent = (procent * 100).rounded() / 100
        var z = ""
        let x = "+"
        let y = "-"
        procent > 0 ? (z = x) : (z = y)
        
        resultSummDepozit2.text = "+ " + "\(rezalt.rounded())" + "$\n" + z + " \(procent)" + "%"
        changeCollorIsNumberInString(myUILabel: resultSummDepozit2, fontSize: 30, collor: .systemYellow)
        
    }
  
    
    
    //MARK: карточка 4
    private func contentCardFour(){
        //фоновая карточка 2
        contentView.addSubview(viewCardFour)
        viewCardFour.translatesAutoresizingMaskIntoConstraints = false
        viewCardFour.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 0.2)
        viewCardFour.layer.cornerRadius = 15
        viewCardFour.topAnchor.constraint(equalTo: viewCardTree.bottomAnchor, constant: 50).isActive = true
        viewCardFour.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10).isActive = true
        viewCardFour.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10).isActive = true
        viewCardFour.heightAnchor.constraint(equalToConstant: 2500).isActive = true
        
        //лейбл топ
        let topLabel = factoryLabel.fabricLabelForStatistiks(addSubview: viewCardFour)
        topLabel.text = "АНАЛИЗ ОШИБОЧНЫХ ДЕЙСТВИЙ ПО КАТЕГОРИЯМ"
        topLabel.topAnchor.constraint(equalTo: viewCardFour.topAnchor, constant: 0).isActive = true
        
        // описание
        let discriptionLabel = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardFour)
        discriptionLabel.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        let countDeal = allDataTradeStatistics.allCounDeal()
        discriptionLabel.text = "Всего сделок: " + "\(countDeal)"
        changeCollorIsNumberInString(myUILabel: discriptionLabel, fontSize: 22, collor: .systemYellow)
        discriptionLabel.topAnchor.constraint(equalTo: topLabel.bottomAnchor, constant: 20).isActive = true
        discriptionLabel.leadingAnchor.constraint(equalTo: viewCardTree.leadingAnchor, constant: 10).isActive = true
        discriptionLabel.textAlignment = .center
        
       
        
        // функция добавляет горизонтальные диаграммы колличества ошибок
        func createdHorisontDiagrams(toTopConstraint: UIView, valueTopConst: CGFloat, textUpLine: String, textNumbINLine: Int) -> UIView {
            
            let nameViewBack = UIView()
            viewCardFour.addSubview(nameViewBack)
            nameViewBack.backgroundColor = .systemCyan.withAlphaComponent(0.1)
            nameViewBack.translatesAutoresizingMaskIntoConstraints = false
            nameViewBack.heightAnchor.constraint(equalToConstant: 20).isActive = true
            nameViewBack.leadingAnchor.constraint(equalTo: viewCardFour.leadingAnchor, constant: 10).isActive = true
            nameViewBack.trailingAnchor.constraint(equalTo: viewCardFour.trailingAnchor, constant: -10).isActive = true
            nameViewBack.topAnchor.constraint(equalTo: toTopConstraint.bottomAnchor, constant: valueTopConst).isActive = true
            nameViewBack.layer.cornerRadius = 5
            
            let nameView = UIView()
            viewCardFour.addSubview(nameView)
            nameView.backgroundColor = .systemCyan
            nameView.translatesAutoresizingMaskIntoConstraints = false
            nameView.heightAnchor.constraint(equalToConstant: 20).isActive = true
            nameView.leadingAnchor.constraint(equalTo: viewCardFour.leadingAnchor, constant: 10).isActive = true
            nameView.widthAnchor.constraint(equalToConstant: 200).isActive = true
            nameView.topAnchor.constraint(equalTo: toTopConstraint.bottomAnchor, constant: valueTopConst).isActive = true
            nameView.layer.cornerRadius = 5
            
          
            
            let textUpline = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardFour )
            textUpline.text = textUpLine
            textUpline.numberOfLines = 0
            textUpline.font = UIFont.systemFont(ofSize: 18, weight: .medium)
            textUpline.bottomAnchor.constraint(equalTo: nameView.topAnchor, constant: 1).isActive = true
            textUpline.leadingAnchor.constraint(equalTo: viewCardFour.leadingAnchor, constant: 10).isActive = true
            textUpline.trailingAnchor.constraint(equalTo: viewCardFour.trailingAnchor, constant: -10).isActive = true
            
            let textINline = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardFour)
            textINline.font = UIFont.systemFont(ofSize: 16, weight: .heavy)
            
          //  let count = allDataTradeStatistics.countMistakes()
      

            textINline.text = String(textNumbINLine) + " раз(a)  " // +  "(\(proc)%)"
            
            textINline.leadingAnchor.constraint(equalTo: nameView.leadingAnchor, constant: 10).isActive = true
         //   textINline.centerXAnchor.constraint(equalTo: nameView.centerXAnchor, constant: 0).isActive = true
            textINline.centerYAnchor.constraint(equalTo: nameView.centerYAnchor, constant: 0).isActive = true
  
            return nameView
        }
       
        
        let count = allDataTradeStatistics.countMistakes()
    
        let cons3: CGFloat = 70
        let cons2: CGFloat = 60
        //линии графика по порядку
        lineChart1 = createdHorisontDiagrams(toTopConstraint: viewCardTree, valueTopConst: 175, textUpLine: "Преждевременный вход (жадность)", textNumbINLine: count[0])
        lineChart2 = createdHorisontDiagrams(toTopConstraint: lineChart1, valueTopConst: cons3, textUpLine: "Преждевременно закрыл позицию (страх)", textNumbINLine: count[1])
        lineChart3 = createdHorisontDiagrams(toTopConstraint: lineChart2, valueTopConst: cons2, textUpLine: "Не установлен stop-loss", textNumbINLine: count[2])
        lineChart4 = createdHorisontDiagrams(toTopConstraint: lineChart3, valueTopConst: cons2, textUpLine: "Нужно было оставить часть позиции", textNumbINLine: count[3])
        lineChart5 = createdHorisontDiagrams(toTopConstraint: lineChart4, valueTopConst: cons2, textUpLine: "Нужно было зайти в сделку частями", textNumbINLine: count[4])
        lineChart6 = createdHorisontDiagrams(toTopConstraint: lineChart5, valueTopConst: cons2, textUpLine: "Невнимательность", textNumbINLine: count[5])
        lineChart7 = createdHorisontDiagrams(toTopConstraint: lineChart6, valueTopConst: cons3, textUpLine: "Не проанализированы все тайм фреймы", textNumbINLine: count[6])
        lineChart8 = createdHorisontDiagrams(toTopConstraint: lineChart7, valueTopConst: 90, textUpLine: "Не была закрыта позиция после достижения цели или появления оснований", textNumbINLine: count[7])
        lineChart9 = createdHorisontDiagrams(toTopConstraint: lineChart8, valueTopConst: cons3, textUpLine: "Была прибыль, но получилсяя убыток, не переставлен стоп в безубыток", textNumbINLine: count[8])
        lineChart10 = createdHorisontDiagrams(toTopConstraint: lineChart9, valueTopConst: cons3, textUpLine: "Выполнен переворот позиции на эмoциях", textNumbINLine: count[9])
        lineChart11 = createdHorisontDiagrams(toTopConstraint: lineChart10, valueTopConst: cons2, textUpLine: "Вход в памп (ракету) на эмоциях", textNumbINLine: count[10])
        lineChart12 = createdHorisontDiagrams(toTopConstraint: lineChart11, valueTopConst: cons2, textUpLine: "Неправильно расчитан риск в сделке", textNumbINLine: count[11])
        lineChart13 = createdHorisontDiagrams(toTopConstraint: lineChart12, valueTopConst: cons2, textUpLine: "Не было поджатия цены к уровню", textNumbINLine: count[12])
        lineChart14 = createdHorisontDiagrams(toTopConstraint: lineChart13, valueTopConst: cons3, textUpLine: "Интуитивный вход в сделку или на эмоциях, без оснований", textNumbINLine: count[13])
        lineChart15 = createdHorisontDiagrams(toTopConstraint: lineChart14, valueTopConst: cons3, textUpLine: "Поздняя или преждевременная отработка ретеста", textNumbINLine: count[14])
        lineChart16 = createdHorisontDiagrams(toTopConstraint: lineChart15, valueTopConst: cons3, textUpLine: "Торговля в уставшем, нестабильном эмоциональном состоянии", textNumbINLine: count[15])
        lineChart17 = createdHorisontDiagrams(toTopConstraint: lineChart16, valueTopConst: cons2, textUpLine: "Не был установлен stop-profit", textNumbINLine: count[16])
        lineChart18 = createdHorisontDiagrams(toTopConstraint: lineChart17, valueTopConst: cons3, textUpLine: "Некачественный анализ поводырей или торговля против поводыря", textNumbINLine: count[17])
        lineChart19 = createdHorisontDiagrams(toTopConstraint: lineChart18, valueTopConst: cons2, textUpLine: "Упущен новостной фон", textNumbINLine: count[18])
        lineChart20 = createdHorisontDiagrams(toTopConstraint: lineChart19, valueTopConst: cons2, textUpLine: "Некачественный анализ объемов", textNumbINLine: count[19])
        lineChart21 = createdHorisontDiagrams(toTopConstraint: lineChart20, valueTopConst: cons3, textUpLine: "Не учтены зоны ликвидаций stop-loss (механика рынка)", textNumbINLine: count[20])
        lineChart22 = createdHorisontDiagrams(toTopConstraint: lineChart21, valueTopConst: cons3, textUpLine: "Не плноценный анализ всех тайм фреймов", textNumbINLine: count[21])
        lineChart23 = createdHorisontDiagrams(toTopConstraint: lineChart22, valueTopConst: cons3, textUpLine: "Торговля после плохой или очень прибыльной сделки", textNumbINLine: count[22])
        lineChart24 = createdHorisontDiagrams(toTopConstraint: lineChart23, valueTopConst: cons3, textUpLine: "Торговля после нарушения дневного риска", textNumbINLine: count[23])
        lineChart25 = createdHorisontDiagrams(toTopConstraint: lineChart24, valueTopConst: cons2, textUpLine: "Повышенное торговое плечо", textNumbINLine: count[24])
        lineChart26 = createdHorisontDiagrams(toTopConstraint: lineChart25, valueTopConst: cons2, textUpLine: "Вход в ”первую попавшуюся сделку", textNumbINLine: count[25])
        lineChart27 = createdHorisontDiagrams(toTopConstraint: lineChart26, valueTopConst: cons2, textUpLine: "Вход в ”первую попавшуюся сделку", textNumbINLine: count[26])
        lineChart28 = createdHorisontDiagrams(toTopConstraint: lineChart27, valueTopConst: cons3, textUpLine: "Плохой анализ общего наратива рынка или поведения цены инструмента", textNumbINLine: count[27])
    }
    
}










extension ForecastViewController {
  //MARK: для анимированного увеличения ширины колонны графика
     func animatedLineChart(viewObject: UIView, size: CGFloat) {
        if let widthConstraint = viewObject.constraints.first(where: { $0.firstAttribute == .width }) {
            widthConstraint.isActive = false
         }
        let newwidthConstraint = viewObject.widthAnchor.constraint(equalToConstant: size)
        newwidthConstraint.isActive = true
        // Анимация
        UIView.animate(withDuration: 1.5, delay: 0, animations: {
            self.view.layoutIfNeeded()
        })
    }
    
    
    //MARK:  функция меняет все цифры в тексте UILabel на нужный шрифт и цвет
    func changeCollorIsNumberInString( myUILabel: UILabel, fontSize: CGFloat, collor:  UIColor  ) {
        if let text = myUILabel.text {
            let attributedString = NSMutableAttributedString(string: text)
            for (i, character) in text.enumerated() {
              
                if character.isNumber {
                    
                    attributedString.addAttribute(.foregroundColor, value: collor, range: NSRange(location: i, length: 1))
                    
                   
                    let customFont = UIFont.boldSystemFont(ofSize: fontSize)
                    attributedString.addAttribute(.font, value: customFont, range: NSRange(location: i, length: 1))
                }
            }
       
            myUILabel.attributedText = attributedString
        }
    }
    
    // MARK: - жест для скрытия клавиатуры при нажатии на любое место экрана
    func hideKeyBoard() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)  // это все для жеста - убрать клавиатуру
    }

    
    @objc func hideKeyboard() { // функция убирает клавиатуру при нажатии на экран в любом месте
           view.endEditing(true)
        calculateCardTwo()
        calculateCardTwo2()
       }
    
    
//    //MARK: для анимированного увеличения ШИРИНЫ колонны графика
//    func animatedLineChart2(viewObject: UIView, size: CGFloat, completion: (() -> Void)? = nil) {
//        if let widthConstraint = viewObject.constraints.first(where: { $0.firstAttribute == .width }) {
//            widthConstraint.isActive = false
//        }
//        let newWidthConstraint = viewObject.widthAnchor.constraint(equalToConstant: size)
//        newWidthConstraint.isActive = true
//        
//        // Анимация
//        UIView.animate(withDuration: 1.5, delay: 0, options: [], animations: {
//            self.view.layoutIfNeeded()
//        }, completion: { _ in
//            // Вызов завершения, если он передан
//            completion?()
//        })
//    }
    
    
    // MARK: - жест СВАЙП ВПРАВО от левого края
    func swipeRight() {
        let tapGesture2 = UISwipeGestureRecognizer(target: self, action: #selector(swipeLeftFunc))
        tapGesture2.direction = .right
        tapGesture2.cancelsTouchesInView = false
        self.view.addGestureRecognizer(tapGesture2)
    }
    @objc func swipeLeftFunc(_ gesture: UISwipeGestureRecognizer) {
        let location = gesture.location(in: view)
        if location.x < 100 {
            self.navigationController?.popViewController(animated:  true) // выход на предыдущ экран
        }
    }
    

    
}
