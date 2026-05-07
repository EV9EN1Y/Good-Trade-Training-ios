//
//  RiskViewController.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 22.10.2024.
//

import UIKit

class RiskViewController: BaseViewController, UIScrollViewDelegate, UINavigationControllerDelegate {
    
    let manager = CoreDataManager.shared // доступ к функциям по базе данных из кор
    
    var main: MainTapeCell? // получил доступ к данным из базы данных
    
    let fabricLabel = FactoryLabel()
    let forecastViewController = ForecastViewController()
    private var allDataTradeStatistics = AllDataTradeStatistics()
    
    private let scrollMainView = UIScrollView()
    
    private let  contentOfscrollView = UIView()
    
    
    private let viewCardOne = UIView()
    private var topLabelAllProfit = UILabel()
    private let topLabelAllProfitRezalt = UILabel()
    
    private let viewViewChartOne = UIView()
    private let viewViewOneCharttwo = UIView()
    private let procentProfitDeal = UILabel()
    private let valueProftDeal = UILabel()
    
    private let viewViewOneChartTwo = UIView()
    private let procentLossDeal = UILabel()
    private let valueLossDeal = UILabel()
    private var allDeal = Int()
    
    private let viewCardTwo = UIView()
    private let towerOne = UIView()
    private let towerTwo = UIView()
    private var valueHeightTowerOne: CGFloat = 10
    private var valueHeightTowerTwo: CGFloat = 10
    
    // первый график - дуга
    private let chartCircleView = UIView()
    let arcLayer = CAShapeLayer()
    
    // второй график - дуга
    private let chartCircleViewTwo = UIView()
    let arcLayer2 = CAShapeLayer()
    private var valueMidleProfit = String()
    private var valueMidleLoss = String()
    
    private var maxLoss = String()
    private var maxProfit = String()
    
    private let viewCardTree = UIView()
    
    private let midleCountTheoryRiskLabel = UILabel()
    private let midleCountTheoryRiskValue = UILabel()
    
    private let midleCountFactualRiskLabel = UILabel()
    private let midleCountFactualRiskValue = UILabel()
    
    private var countDealOverStateRisk = String()
    
    private var midleLossTheory = String()
    
    private let viewCardFour = UIView()
    
    
    private let valueDrowDown = String()
    private let valueDrowDownFactualLabel = String()
    private let valueDrowDownTheoryLabel = String()
    
    let towerDrowDownFactual = UIView()
    let towerDrowDown = UIView()
    let towerDrowDownTheory = UIView()
    
    let towerDrowUp = UIView()
    let towerFactualDrowUp = UIView()
    let towerTheoryDrowUp = UIView()
    
    
    var labelDrowDown2 = UILabel()
    var labelDrowDownFactualLabel2 = UILabel()
    var labelDrowUp2 = UILabel()
    var labelTheoryDrowUp2 = UILabel()
    var labelFactualDrowUp2 = UILabel()
    var labelDrowDownTheoryLabel2 = UILabel()
   
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 57/255, green: 62/266, blue: 70/255, alpha: 1)
        
        setupAllObject()
        appendHeader()
        appendFooter()
    }
    
    override func viewDidLayoutSubviews() { // действия после загрузки всех вью
        super.viewDidLayoutSubviews()
        //
        var piValue1: CGFloat = 0
        var piValue2: CGFloat = 0
        
        let valueProfit = CGFloat(allDataTradeStatistics.procentProfitDeal())
        let valueLoss = CGFloat(allDataTradeStatistics.procentLossDeal())
        
        let pi12 = -CGFloat.pi / 1
        let pi25 = -(5 * CGFloat.pi) / 6
        let pi37 = -(3 * CGFloat.pi) / 4.4
        let pi50 = -(2 * CGFloat.pi) / 4
        let pi62 = -(CGFloat.pi) / 3
        let pi75 = -(CGFloat.pi) / 4
        let pi85: CGFloat = 0
        let pi100 = (CGFloat.pi) / 8
        
        if (0...15).contains(valueProfit) {
            piValue1 = pi12
        } else if (15...30).contains(valueProfit) {
            piValue1 = pi25
        } else if (30...45).contains(valueProfit) {
            piValue1 = pi37
        } else if (45...60).contains(valueProfit) {
            piValue1 = pi50
        } else if (60...75).contains(valueProfit) {
            piValue1 = pi62
        } else if (75...90).contains(valueProfit) {
            piValue1 = pi75
        } else if (90...100).contains(valueProfit) {
            piValue1 = pi85
        } else {
            piValue1 = pi100
        }
        
        if (0...15).contains(valueLoss) {
            piValue2 = pi12
        } else if (15...30).contains(valueLoss) {
            piValue2 = pi25
        } else if (30...45).contains(valueLoss) {
            piValue2 = pi37
        } else if (45...60).contains(valueLoss) {
            piValue2 = pi50
        } else if (60...75).contains(valueLoss) {
            piValue2 = pi62
        } else if (75...90).contains(valueLoss) {
            piValue2 = pi75
        } else if (90...100).contains(valueLoss) {
            piValue2 = pi85
        } else {
            piValue2 = pi100
        }
        
        updateArcPath(startAngle: -CGFloat.pi / 0.9, endAngle: piValue1) // откуда стартует и где останавливается
        animateArc()
        
        self.updateArcPathTwo(startAngle2: -CGFloat.pi / 0.9, endAngle2: piValue2 ) // откуда стартует и где останавливается
        self.animateArcTwo()
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        let maxHeight: Decimal = 200.0
        _ = allDataTradeStatistics.procentProfitDeal()
        var profit = abs(allDataTradeStatistics.middleRezaltAllProfitDeals())
        var loss = abs(allDataTradeStatistics.middleRezaltAllLossDeals())
        
        profit == 0 || profit.isNaN ? (profit = 1) : ()
        loss == 0 || loss.isNaN ? (loss = 1) : ()
        
        var rezProfitSize: Decimal = 0
        var rezLossSize: Decimal = 0
        
        let maxValue = max(profit, loss)
        
        if maxValue == profit {
            rezProfitSize = maxHeight
            let r1 = (loss / profit) * 100
            rezLossSize = (r1 / 100 ) * maxHeight
            
        }
        
        if maxValue == loss {
            rezLossSize = maxHeight
            let r1 = (profit / loss) * 100
            rezProfitSize = (r1 / 100 ) * maxHeight
            
        }
        
        aniatedTowerChart(viewObject: towerOne, size: CGFloat(truncating: rezProfitSize as NSDecimalNumber)) //
        
        
        aniatedTowerChart(viewObject: towerTwo, size: CGFloat(truncating: rezLossSize as NSDecimalNumber)) //
    }
    
    
    
    
    
    
    
    
    
    
    private func  setupAllObject() {
        
        setupScroll()
        setupContentView()
        
        setupRingChart()
        animateArc()
        animateArcTwo()
        
        self.contentViewCardOne()
        
        self.setupRingChartTwo()
        self.contentViewCardTwo()
        self.contentViewCardTree()
        self.contentViewCardFour()
        self.contentViewCardFive()
        
        swipeRight()
    }
    
 
    
    //метод для выполнения методов при отпределенной величине скролла
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let scrollThreshold: CGFloat = 1000.0
        if scrollView.contentOffset.y >= scrollThreshold {
            
            let valuechart1 =  allDataTradeStatistics.middleFactualLossProcentRezalt() - abs(allDataTradeStatistics.middleDrawDownRisk())
            let chart1 = NSDecimalNumber(decimal: valuechart1).doubleValue

            let chart2 = NSDecimalNumber(decimal: allDataTradeStatistics.middleFactualLossProcentRezalt()).doubleValue
            
            let chart3 = NSDecimalNumber(decimal: allDataTradeStatistics.middleTheoryRisk()).doubleValue
             
             let countNew0: [Double] = [abs(chart2), abs(chart1), abs(chart3)]
             
             let rezSize = allDataTradeStatistics.dinamicSizeChartsMax(viewWidth: 315, charts: countNew0)

            animatedLineChart2(viewObject: self.towerDrowDown, size: rezSize[0] + 60) {
                self.animatedLineChart2(viewObject: self.towerDrowDownFactual, size: rezSize[1] + 60) {
                    self.animatedLineChart2(viewObject: self.towerDrowDownTheory, size: rezSize[2] + 60)
                    
                }
            }
        }

    let scrollThreshold2: CGFloat = 1680.0
    if scrollView.contentOffset.y >= scrollThreshold2 {
        
        let chart1 = NSDecimalNumber(decimal: allDataTradeStatistics.middleDrawDownProfit()).doubleValue

        let chart2 = NSDecimalNumber(decimal: allDataTradeStatistics.middleFactualProfitProcentRezalt()).doubleValue
        
        let chart3 = NSDecimalNumber(decimal: allDataTradeStatistics.middleTakeProfit()).doubleValue
         
         let countNew0: [Double] = [abs(chart1), abs(chart2), abs(chart3)]
         
         let rezSize = allDataTradeStatistics.dinamicSizeChartsMax(viewWidth: 315, charts: countNew0)
        
        animatedLineChart2(viewObject: self.towerDrowUp, size: rezSize[0] + 60) {
            self.animatedLineChart2(viewObject: self.towerFactualDrowUp, size: rezSize[1] + 60) {
                self.animatedLineChart2(viewObject: self.towerTheoryDrowUp, size: rezSize[2] + 60)
                
            }
        }
    }
}

    
    


    //MARK: ОБЩИЙ СКРОЛ
    private func  setupScroll(){
        view.addSubview(scrollMainView)
        scrollMainView.translatesAutoresizingMaskIntoConstraints = false
        scrollMainView.backgroundColor = .clear
        scrollMainView.topAnchor.constraint(equalTo: view.topAnchor, constant: 70).isActive = true
        scrollMainView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -65).isActive = true
        scrollMainView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0).isActive = true
        scrollMainView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0).isActive = true
        scrollMainView.alwaysBounceVertical = true
        scrollMainView.delegate = self

    }
    //MARC: КОНТЕНТ ВЬЮ ДЛЯ ОБЩЕГО СКРОЛЛА
    private func  setupContentView(){
        scrollMainView.addSubview(contentOfscrollView)
        contentOfscrollView.translatesAutoresizingMaskIntoConstraints = false
        contentOfscrollView.backgroundColor = .clear
        contentOfscrollView.topAnchor.constraint(equalTo: scrollMainView.topAnchor).isActive = true
        contentOfscrollView.bottomAnchor.constraint(equalTo: scrollMainView.bottomAnchor, constant: 0).isActive = true
        contentOfscrollView.leadingAnchor.constraint(equalTo: scrollMainView.leadingAnchor).isActive = true
        contentOfscrollView.trailingAnchor.constraint(equalTo: scrollMainView.trailingAnchor).isActive = true
        contentOfscrollView.widthAnchor.constraint(equalTo: scrollMainView.widthAnchor).isActive = true
        contentOfscrollView.heightAnchor.constraint(equalToConstant: 3000).isActive = true
    }
    
   
    //MARK: КАРТОЧКА 1
    private func contentViewCardOne(){
        //фоновая карточка 1
        contentOfscrollView.addSubview(viewCardOne)
        viewCardOne.translatesAutoresizingMaskIntoConstraints = false
        viewCardOne.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 0.2)
        viewCardOne.layer.cornerRadius = 15
        viewCardOne.topAnchor.constraint(equalTo: contentOfscrollView.topAnchor, constant: 10).isActive = true
        viewCardOne.leadingAnchor.constraint(equalTo: contentOfscrollView.leadingAnchor, constant: 10).isActive = true
        viewCardOne.trailingAnchor.constraint(equalTo: contentOfscrollView.trailingAnchor, constant: -10).isActive = true
        viewCardOne.heightAnchor.constraint(equalToConstant: 360).isActive = true
        
        // лейбл топ
        topLabelAllProfit = fabricLabel.fabricLabelForStatistiks(addSubview: viewCardOne)
        topLabelAllProfit.text = "ОБЩАЯ ИТОГОВАЯ ПРИБЫЛЬ"
        topLabelAllProfit.topAnchor.constraint(equalTo: viewCardOne.topAnchor, constant: 0).isActive = true
      
        
        
            // лейбл значение прибыль
            self.viewCardOne.addSubview(self.topLabelAllProfitRezalt)
            self.topLabelAllProfitRezalt.translatesAutoresizingMaskIntoConstraints = false
            let text1 = "$"
            self.topLabelAllProfitRezalt.text = "\(self.allDataTradeStatistics.allProfit())" + text1
            self.topLabelAllProfitRezalt.textAlignment = .center
        self.topLabelAllProfitRezalt.textColor = .white//systemGreen
            self.topLabelAllProfitRezalt.font = .systemFont(ofSize: 30, weight: .medium)
            self.topLabelAllProfitRezalt.topAnchor.constraint(equalTo: self.topLabelAllProfit.bottomAnchor, constant: 10).isActive = true
            self.topLabelAllProfitRezalt.centerXAnchor.constraint(equalTo: self.viewCardOne.centerXAnchor).isActive = true
        
        
        // вью линия
        let lineView1 = UIView()
        lineView1.translatesAutoresizingMaskIntoConstraints = false
        viewCardOne.addSubview(lineView1)
        lineView1.backgroundColor = .white.withAlphaComponent(0.2)
        lineView1.layer.cornerRadius = 0.5
        lineView1.topAnchor.constraint(equalTo: topLabelAllProfitRezalt.bottomAnchor, constant: 10).isActive = true
        lineView1.leadingAnchor.constraint(equalTo: viewCardOne.leadingAnchor, constant: 5).isActive = true
        lineView1.trailingAnchor.constraint(equalTo: viewCardOne.trailingAnchor, constant: -5).isActive = true
        lineView1.heightAnchor.constraint(equalToConstant: 1).isActive = true
        
        //  фон под график 1
        viewCardOne.addSubview(viewViewChartOne)
        viewViewChartOne.translatesAutoresizingMaskIntoConstraints = false
        viewViewChartOne.backgroundColor = .white.withAlphaComponent(0.1)
        viewViewChartOne.layer.cornerRadius = 10
        viewViewChartOne.layer.masksToBounds = false

        viewViewChartOne.topAnchor.constraint(equalTo: lineView1.bottomAnchor, constant: 10).isActive = true
        viewViewChartOne.heightAnchor.constraint(equalToConstant: 210).isActive = true
        viewViewChartOne.leadingAnchor.constraint(equalTo: viewCardOne.leadingAnchor, constant: 10).isActive = true
        viewViewChartOne.widthAnchor.constraint(equalToConstant: 180).isActive = true
        
        
        //лейбл внутри графика 1
        viewViewChartOne.addSubview(procentProfitDeal)
        procentProfitDeal.translatesAutoresizingMaskIntoConstraints = false
        let text2 = "%"
        procentProfitDeal.text = "\(allDataTradeStatistics.procentProfitDeal())" + text2
        procentProfitDeal.textAlignment = .center
        procentProfitDeal.textColor = .white
        procentProfitDeal.font = .systemFont(ofSize: 30, weight: .black)
        procentProfitDeal.topAnchor.constraint(equalTo: viewViewChartOne.topAnchor, constant: 70).isActive = true
        procentProfitDeal.centerXAnchor.constraint(equalTo: viewViewChartOne.centerXAnchor).isActive = true
        
        // лейбл прибыльных сделок 1
        let labelCountProfitDeal = UILabel()
        viewViewChartOne.addSubview(labelCountProfitDeal)
        labelCountProfitDeal.translatesAutoresizingMaskIntoConstraints = false
        labelCountProfitDeal.text = " Прибыльных\n сделок:"
        labelCountProfitDeal.textAlignment = .center
        labelCountProfitDeal.textColor = .white
        labelCountProfitDeal.numberOfLines = 0
        labelCountProfitDeal.font = .systemFont(ofSize: 18, weight: .medium)
        labelCountProfitDeal.topAnchor.constraint(equalTo: procentProfitDeal.topAnchor, constant: 55).isActive = true
        labelCountProfitDeal.centerXAnchor.constraint(equalTo: viewViewChartOne.centerXAnchor).isActive = true
        
        //лейбл 1
        viewViewChartOne.addSubview(valueProftDeal)
        valueProftDeal.translatesAutoresizingMaskIntoConstraints = false
        
        valueProftDeal.text = "\(allDataTradeStatistics.allCountProfitDeal())"
        valueProftDeal.textAlignment = .center
        valueProftDeal.textColor = .white
        valueProftDeal.numberOfLines = 0
        valueProftDeal.font = .systemFont(ofSize: 24, weight: .black)
        valueProftDeal.topAnchor.constraint(equalTo: labelCountProfitDeal.bottomAnchor, constant: 5).isActive = true
        valueProftDeal.centerXAnchor.constraint(equalTo: viewViewChartOne.centerXAnchor).isActive = true
        
        //  фон под график 2 _______________________________________________________________________________________________________________
        viewCardOne.addSubview(viewViewOneChartTwo)
        viewViewOneChartTwo.translatesAutoresizingMaskIntoConstraints = false
        viewViewOneChartTwo.backgroundColor = .white.withAlphaComponent(0.1)
        viewViewOneChartTwo.layer.cornerRadius = 10
        viewViewOneChartTwo.topAnchor.constraint(equalTo: lineView1.bottomAnchor, constant: 10).isActive = true
        viewViewOneChartTwo.heightAnchor.constraint(equalToConstant: 210).isActive = true
        viewViewOneChartTwo.trailingAnchor.constraint(equalTo: viewCardOne.trailingAnchor, constant: -10).isActive = true
        viewViewOneChartTwo.widthAnchor.constraint(equalToConstant: 180).isActive = true
        
       
        //лейбл внутри графика 2
        viewViewOneChartTwo.addSubview(procentLossDeal)
        procentLossDeal.translatesAutoresizingMaskIntoConstraints = false
        let text3 = "%"
        procentLossDeal.text = "\(allDataTradeStatistics.procentLossDeal())" + text3
        procentLossDeal.textAlignment = .center
        procentLossDeal.textColor = .white
        procentLossDeal.font = .systemFont(ofSize: 30, weight: .black)
        procentLossDeal.topAnchor.constraint(equalTo: viewViewOneChartTwo.topAnchor, constant: 70).isActive = true
        procentLossDeal.centerXAnchor.constraint(equalTo: viewViewOneChartTwo.centerXAnchor).isActive = true
        
        // лейбл убыточных сделок 2
        let labelCountLossDeal = UILabel()
        viewViewOneChartTwo.addSubview(labelCountLossDeal)
        labelCountLossDeal.translatesAutoresizingMaskIntoConstraints = false
        labelCountLossDeal.text = " Убыточных\n сделок:"
        labelCountLossDeal.textAlignment = .center
        labelCountLossDeal.textColor = .white
        labelCountLossDeal.numberOfLines = 0
        labelCountLossDeal.font = .systemFont(ofSize: 18, weight: .medium)
        labelCountLossDeal.topAnchor.constraint(equalTo: procentProfitDeal.topAnchor, constant: 55).isActive = true
        labelCountLossDeal.centerXAnchor.constraint(equalTo: viewViewOneChartTwo.centerXAnchor).isActive = true
        
        //лейбл число убыточных 2
        viewViewOneChartTwo.addSubview(valueLossDeal)
        valueLossDeal.translatesAutoresizingMaskIntoConstraints = false
        valueLossDeal.text = "\(allDataTradeStatistics.allCountLossDeal())"
        valueLossDeal.textAlignment = .center
        valueLossDeal.textColor = .white
        valueLossDeal.numberOfLines = 0
        valueLossDeal.font = .systemFont(ofSize: 24, weight: .black)
        valueLossDeal.topAnchor.constraint(equalTo: labelCountProfitDeal.bottomAnchor, constant: 5).isActive = true
        valueLossDeal.centerXAnchor.constraint(equalTo: viewViewOneChartTwo.centerXAnchor).isActive = true
        
        // лейбл общий внизу первой карточки
        let labelBottonCardOne = fabricLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardOne)
       
        labelBottonCardOne.text = "Всего сделок: " + "\(allDataTradeStatistics.allCounDeal())"
        labelBottonCardOne.font = .systemFont(ofSize: 18, weight: .black)
        labelBottonCardOne.bottomAnchor.constraint(equalTo: viewCardOne.bottomAnchor, constant: -5).isActive = true
        labelBottonCardOne.centerXAnchor.constraint(equalTo: viewCardOne.centerXAnchor).isActive = true
        changeCollorIsNumberInString(myUILabel: labelBottonCardOne, fontSize: 26, collor: .yellow)
        
    }
    
    //  первый круговой график зеленый
    private func setupRingChart() {
        viewViewChartOne.addSubview(chartCircleView)
            chartCircleView.translatesAutoresizingMaskIntoConstraints = false
        chartCircleView.backgroundColor = .clear//.systemRed
            chartCircleView.layer.cornerRadius = 75

            chartCircleView.topAnchor.constraint(equalTo: viewViewChartOne.topAnchor, constant: 15).isActive = true
            chartCircleView.leadingAnchor.constraint(equalTo: viewViewChartOne.leadingAnchor, constant: 15).isActive = true
            chartCircleView.widthAnchor.constraint(equalToConstant: 150).isActive = true
            chartCircleView.heightAnchor.constraint(equalToConstant: 150).isActive = true
        
        arcLayer.strokeColor = UIColor.systemGreen.cgColor
        arcLayer.fillColor = UIColor.clear.cgColor
        arcLayer.lineWidth = 15
        arcLayer.lineCap = .round // Определяет, как обрабатываются концы линий (например, закругленные или срезанные
        chartCircleView.layer.addSublayer(arcLayer)

        }

        private func updateArcPath(startAngle: CGFloat, endAngle: CGFloat) {
            let center = CGPoint(x: chartCircleView.bounds.midX, y: chartCircleView.bounds.midY) // центр круга
            let radius = min(chartCircleView.bounds.width, chartCircleView.bounds.height) / 2 - arcLayer.lineWidth / 2 // настройка радиуса дуги
            let path = UIBezierPath(arcCenter: center, radius: radius, startAngle: startAngle, endAngle: endAngle, clockwise: true)
            arcLayer.path = path.cgPath
        }
    
        private func animateArc() {
            let animation = CABasicAnimation(keyPath: "strokeEnd")
            animation.fromValue = 0
            animation.toValue = 1
            animation.duration = 2
            animation.fillMode = .forwards
            animation.isRemovedOnCompletion = false
            arcLayer.add(animation, forKey: "arcAnimation")
        }
    
//  второй крговой график красный
    private func setupRingChartTwo() {
        viewViewOneChartTwo.addSubview(chartCircleViewTwo)
        chartCircleViewTwo.translatesAutoresizingMaskIntoConstraints = false
        chartCircleViewTwo.backgroundColor = .clear
        chartCircleViewTwo.layer.cornerRadius = 75

        chartCircleViewTwo.topAnchor.constraint(equalTo: viewViewOneChartTwo.topAnchor, constant: 15).isActive = true
        chartCircleViewTwo.trailingAnchor.constraint(equalTo: viewViewOneChartTwo.trailingAnchor, constant: -15).isActive = true
        chartCircleViewTwo.widthAnchor.constraint(equalToConstant: 150).isActive = true
        chartCircleViewTwo.heightAnchor.constraint(equalToConstant: 150).isActive = true
        
        arcLayer2.strokeColor = UIColor.systemRed.cgColor
        arcLayer2.fillColor = UIColor.clear.cgColor
        arcLayer2.lineWidth = 15
        arcLayer2.lineCap = .round // Определяет, как обрабатываются концы линий (например, закругленные или срезанные
        chartCircleViewTwo.layer.addSublayer(arcLayer2)

        }

    private func updateArcPathTwo(startAngle2: CGFloat, endAngle2: CGFloat) {
        let center2 = CGPoint(x: chartCircleViewTwo.bounds.midX, y: chartCircleViewTwo.bounds.midY) // центр круга
        let radius2 = min(chartCircleViewTwo.bounds.width, chartCircleViewTwo.bounds.height) / 2 - arcLayer2.lineWidth / 2 // настройка радиуса дуги
        let path2 = UIBezierPath(arcCenter: center2, radius: radius2, startAngle: startAngle2, endAngle: endAngle2, clockwise: true)
        arcLayer2.path = path2.cgPath
    }
    
    private func animateArcTwo() {
        let animation2 = CABasicAnimation(keyPath: "strokeEnd")
        animation2.fromValue = 0
        animation2.toValue = 1
        animation2.duration = 2
        animation2.fillMode = .forwards
        animation2.isRemovedOnCompletion = false
        arcLayer2.add(animation2, forKey: "arcAnimation")
    }
    
    //MARK: КАРТОЧКА 2
    private func  contentViewCardTwo(){
        //фоновая карточка 2
        contentOfscrollView.addSubview(viewCardTwo)
        viewCardTwo.translatesAutoresizingMaskIntoConstraints = false
        viewCardTwo.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 0.2)
        viewCardTwo.layer.cornerRadius = 15
        viewCardTwo.topAnchor.constraint(equalTo: viewCardOne.bottomAnchor, constant: 50).isActive = true
        viewCardTwo.leadingAnchor.constraint(equalTo: contentOfscrollView.leadingAnchor, constant: 10).isActive = true
        viewCardTwo.trailingAnchor.constraint(equalTo: contentOfscrollView.trailingAnchor, constant: -10).isActive = true
        viewCardTwo.heightAnchor.constraint(equalToConstant: 660).isActive = true
        
        // лейбл соотношение риск прибыль
        let RiskProfitLAbel = fabricLabel.fabricLabelForStatistiks(addSubview: viewCardTwo)
        RiskProfitLAbel.text = "РИСК ПРИБЫЛЬ"
        RiskProfitLAbel.topAnchor.constraint(equalTo: viewCardTwo.topAnchor, constant: 0).isActive = true
        
       
        // столбец диаграмма левый
        viewCardTwo.addSubview(towerOne)
        towerOne.translatesAutoresizingMaskIntoConstraints = false
        towerOne.backgroundColor = .systemGreen.withAlphaComponent(1)
        towerOne.layer.cornerRadius = 5
        towerOne.bottomAnchor.constraint(equalTo: viewCardTwo.bottomAnchor, constant: -350).isActive = true  // нужно изменить при изменениее высоты viewCardTwo
        towerOne.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 20).isActive = true
        towerOne.heightAnchor.constraint(equalToConstant: CGFloat(valueHeightTowerOne)).isActive = true
        towerOne.widthAnchor.constraint(equalToConstant: 50).isActive = true
        
        // лейбл под првой колонной на 2 карточке
        _ = allDataTradeStatistics.procentProfitDeal()
        valueMidleProfit = "\(allDataTradeStatistics.middleRezaltAllProfitDeals())"
        let labelMidleProfit = UILabel()
        viewCardTwo.addSubview(labelMidleProfit)
        labelMidleProfit.translatesAutoresizingMaskIntoConstraints = false
        labelMidleProfit.text = valueMidleProfit
        labelMidleProfit.textAlignment = .center
        labelMidleProfit.textColor = .white
        labelMidleProfit.numberOfLines = 0
        labelMidleProfit.font = .systemFont(ofSize: 18, weight: .medium)
        labelMidleProfit.topAnchor.constraint(equalTo: towerOne.bottomAnchor, constant: 10).isActive = true
        labelMidleProfit.centerXAnchor.constraint(equalTo: towerOne.centerXAnchor).isActive = true
        
        // вью линия
        let lineView2 = UIView()
        lineView2.translatesAutoresizingMaskIntoConstraints = false
        viewCardTwo.addSubview(lineView2)
        lineView2.backgroundColor = .white.withAlphaComponent(0.2)
        lineView2.layer.cornerRadius = 0.5
        lineView2.topAnchor.constraint(equalTo: labelMidleProfit.bottomAnchor, constant: 10).isActive = true
        lineView2.leadingAnchor.constraint(equalTo: viewCardOne.leadingAnchor, constant: 5).isActive = true
        lineView2.trailingAnchor.constraint(equalTo: viewCardOne.trailingAnchor, constant: -5).isActive = true
        lineView2.heightAnchor.constraint(equalToConstant: 1).isActive = true
        
        // столбец диаграмма правый
        viewCardTwo.addSubview(towerTwo)
        towerTwo.translatesAutoresizingMaskIntoConstraints = false
        towerTwo.backgroundColor = .systemRed.withAlphaComponent(1)
        towerTwo.layer.cornerRadius = 5
        towerTwo.bottomAnchor.constraint(equalTo: viewCardTwo.bottomAnchor, constant: -350).isActive = true   // нужно изменить при изменениее высоты viewCardTwo
        towerTwo.leadingAnchor.constraint(equalTo: towerOne.trailingAnchor, constant: 20).isActive = true
        towerTwo.heightAnchor.constraint(equalToConstant: CGFloat(valueHeightTowerTwo)).isActive = true
        towerTwo.widthAnchor.constraint(equalToConstant: 50).isActive = true
      
        // лейбл под левой  колонной на 2 карточке
        valueMidleLoss = "\(allDataTradeStatistics.middleRezaltAllLossDeals())"
        let labelMidleLoss = UILabel()
        viewCardTwo.addSubview(labelMidleLoss)
        labelMidleLoss.translatesAutoresizingMaskIntoConstraints = false
        labelMidleLoss.text = valueMidleLoss
        labelMidleLoss.textAlignment = .center
        labelMidleLoss.textColor = .white
        labelMidleLoss.numberOfLines = 0
        labelMidleLoss.font = .systemFont(ofSize: 18, weight: .medium)
        labelMidleLoss.topAnchor.constraint(equalTo: towerTwo.bottomAnchor, constant: 10).isActive = true
        labelMidleLoss.centerXAnchor.constraint(equalTo: towerTwo.centerXAnchor).isActive = true
        
        // вью квадрат зеленый 2 карточка
        let greenSquare = UIView()
        viewCardTwo.addSubview(greenSquare)
        greenSquare.translatesAutoresizingMaskIntoConstraints = false
        greenSquare.backgroundColor = .systemGreen.withAlphaComponent(0.3)
        greenSquare.layer.cornerRadius = 5
        greenSquare.heightAnchor.constraint(equalToConstant: 30).isActive = true
        greenSquare.widthAnchor.constraint(equalToConstant: 30).isActive = true
        greenSquare.leadingAnchor.constraint(equalTo: labelMidleLoss.trailingAnchor, constant: 40).isActive = true
        greenSquare.topAnchor.constraint(equalTo: viewCardTwo.topAnchor, constant: 70).isActive = true
        
        // вью квадрат красный 2 карточка
        let redSquare = UIView()
        viewCardTwo.addSubview(redSquare)
        redSquare.translatesAutoresizingMaskIntoConstraints = false
        redSquare.backgroundColor = .systemRed.withAlphaComponent(0.3)
        redSquare.layer.cornerRadius = 5
        redSquare.heightAnchor.constraint(equalToConstant: 30).isActive = true
        redSquare.widthAnchor.constraint(equalToConstant: 30).isActive = true
        redSquare.leadingAnchor.constraint(equalTo: labelMidleLoss.trailingAnchor, constant: 40).isActive = true
        redSquare.topAnchor.constraint(equalTo: greenSquare.bottomAnchor, constant: 25).isActive = true
        
        // Средний убыток\n в сделке
        let labelMidleLossRedSquare = UILabel()
        viewCardTwo.addSubview(labelMidleLossRedSquare)
        labelMidleLossRedSquare.translatesAutoresizingMaskIntoConstraints = false
        labelMidleLossRedSquare.text = "Средний убыток\n в сделке:   " + valueMidleLoss
        labelMidleLossRedSquare.textAlignment = .left
        labelMidleLossRedSquare.textColor = .white
        labelMidleLossRedSquare.numberOfLines = 2
        labelMidleLossRedSquare.font = .systemFont(ofSize: 18, weight: .medium)
        labelMidleLossRedSquare.centerYAnchor.constraint(equalTo: redSquare.centerYAnchor, constant: 0).isActive = true
        labelMidleLossRedSquare.leadingAnchor.constraint(equalTo: redSquare.trailingAnchor, constant: 10).isActive = true
        changeCollorIsNumberInString(myUILabel: labelMidleLossRedSquare, fontSize: 18, collor: .systemYellow)
        
        // Средний доход\n в сделке
        let labelMidleProfitGreenSquare = UILabel()
        viewCardTwo.addSubview(labelMidleProfitGreenSquare)
        labelMidleProfitGreenSquare.translatesAutoresizingMaskIntoConstraints = false
        labelMidleProfitGreenSquare.text = "Средний доход\n в сделке:   " + valueMidleProfit
        labelMidleProfitGreenSquare.textAlignment = .left
        labelMidleProfitGreenSquare.textColor = .white
        labelMidleProfitGreenSquare.numberOfLines = 2
        labelMidleProfitGreenSquare.font = .systemFont(ofSize: 18, weight: .medium)
        labelMidleProfitGreenSquare.centerYAnchor.constraint(equalTo: greenSquare.centerYAnchor, constant: 0).isActive = true
        labelMidleProfitGreenSquare.leadingAnchor.constraint(equalTo: greenSquare.trailingAnchor, constant: 10).isActive = true
        changeCollorIsNumberInString(myUILabel: labelMidleProfitGreenSquare, fontSize: 18, collor: .systemYellow)
        
        // картинка макс доход
        let imageMaxProfit = UIImageView()
        viewCardTwo.addSubview(imageMaxProfit)
        let image = UIImage(systemName: "arrowshape.up")
        imageMaxProfit.image = image
        imageMaxProfit.contentMode = .scaleAspectFill
        imageMaxProfit.backgroundColor = .systemGreen.withAlphaComponent(0.3)
        imageMaxProfit.layer.cornerRadius = 5
        imageMaxProfit.tintColor = .green
        imageMaxProfit.translatesAutoresizingMaskIntoConstraints = false
        imageMaxProfit.heightAnchor.constraint(equalToConstant: 30).isActive = true
        imageMaxProfit.widthAnchor.constraint(equalToConstant: 30).isActive = true
        imageMaxProfit.topAnchor.constraint(equalTo: redSquare.bottomAnchor, constant: 25).isActive = true
        imageMaxProfit.leadingAnchor.constraint(equalTo: labelMidleLoss.trailingAnchor, constant: 40).isActive = true
        
        
        // картинка макс убыток
        let imageMaxLoss = UIImageView()
        viewCardTwo.addSubview(imageMaxLoss)
        let imageLoss = UIImage(systemName: "arrowshape.down")
        imageMaxLoss.image = imageLoss
        imageMaxLoss.contentMode = .scaleAspectFill
        imageMaxLoss.backgroundColor = .systemRed.withAlphaComponent(0.3)
        imageMaxLoss.layer.cornerRadius = 5
        imageMaxLoss.tintColor = .red
        imageMaxLoss.translatesAutoresizingMaskIntoConstraints = false
        imageMaxLoss.heightAnchor.constraint(equalToConstant: 30).isActive = true
        imageMaxLoss.widthAnchor.constraint(equalToConstant: 30).isActive = true
        imageMaxLoss.topAnchor.constraint(equalTo: imageMaxProfit.bottomAnchor, constant: 25).isActive = true
        imageMaxLoss.leadingAnchor.constraint(equalTo: labelMidleLoss.trailingAnchor, constant: 40).isActive = true
        
        // maxProfit
        let maxProfitLabel = UILabel()
        viewCardTwo.addSubview(maxProfitLabel)
        maxProfitLabel.translatesAutoresizingMaskIntoConstraints = false
        maxProfit = "\(allDataTradeStatistics.maxLossAllTime())"
        maxProfitLabel.text = "Мах прибыль\n в сделке:   " + maxProfit
        maxProfitLabel.textAlignment = .left
        maxProfitLabel.textColor = .white
        maxProfitLabel.numberOfLines = 2
        maxProfitLabel.font = .systemFont(ofSize: 18, weight: .medium)
        maxProfitLabel.centerYAnchor.constraint(equalTo: imageMaxProfit.centerYAnchor, constant: 0).isActive = true
        maxProfitLabel.leadingAnchor.constraint(equalTo: imageMaxProfit.trailingAnchor, constant: 10).isActive = true
        changeCollorIsNumberInString(myUILabel: maxProfitLabel, fontSize: 18, collor: .systemYellow)
        
        // maxLoss
        let maxLossLabel = UILabel()
        viewCardTwo.addSubview(maxLossLabel)
        maxLossLabel.translatesAutoresizingMaskIntoConstraints = false
        maxLoss = "\(allDataTradeStatistics.maxProfitAllTime())"
        maxLossLabel.text = "Мах убыток\n в сделке:   " + maxLoss
        maxLossLabel.textAlignment = .left
        maxLossLabel.textColor = .white
        maxLossLabel.numberOfLines = 2
        maxLossLabel.font = .systemFont(ofSize: 18, weight: .medium)
        maxLossLabel.centerYAnchor.constraint(equalTo: imageMaxLoss.centerYAnchor, constant: 0).isActive = true
        maxLossLabel.leadingAnchor.constraint(equalTo: imageMaxLoss.trailingAnchor, constant: 10).isActive = true
        changeCollorIsNumberInString(myUILabel: maxLossLabel, fontSize: 18, collor: .systemYellow)
        
        //лейбл фактический средниий доход
        var factualMidleProfitProcent = UILabel()
        factualMidleProfitProcent = fabricLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTwo)
        factualMidleProfitProcent.text = "Фактический средний профит\n (по графику):    " + "\(allDataTradeStatistics.middleFactualProfitProcentRezalt())" + "%"
        factualMidleProfitProcent.font = .systemFont(ofSize: 18, weight: .medium)
        changeCollorIsNumberInString(myUILabel: factualMidleProfitProcent, fontSize: 24, collor: .systemYellow)
        factualMidleProfitProcent.topAnchor.constraint(equalTo: labelMidleProfit.bottomAnchor, constant: 20).isActive = true
        factualMidleProfitProcent.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
        factualMidleProfitProcent.trailingAnchor.constraint(equalTo: viewCardTwo.trailingAnchor, constant: -10).isActive = true
        
        //лейбл фактический средниий убыток
       let factualMidleLossProcent = fabricLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTwo)
        let middleProfProc = allDataTradeStatistics.middleFactualLossProcentRezalt()
        let middleProfProc2: Double = NSDecimalNumber(decimal: middleProfProc).doubleValue
        let middleProfProc3 = String(format: "%.2f", (middleProfProc2))
        factualMidleLossProcent.text = "Фактический средний убыток\n (по графику):     " + "\(middleProfProc3)" + "%"
        factualMidleLossProcent.font = .systemFont(ofSize: 18, weight: .medium)
        changeCollorIsNumberInString(myUILabel: factualMidleLossProcent, fontSize: 24, collor: .systemYellow)
        factualMidleLossProcent.topAnchor.constraint(equalTo: factualMidleProfitProcent.bottomAnchor, constant: 20).isActive = true
        factualMidleLossProcent.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
        factualMidleLossProcent.trailingAnchor.constraint(equalTo: viewCardTwo.trailingAnchor, constant: -10).isActive = true
        
        // соотношение риска и профита по графику
       let factualRiskProfit = fabricLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTwo)
        var riskProf = (allDataTradeStatistics.middleFactualProfitProcentRezalt() / allDataTradeStatistics.middleFactualLossProcentRezalt())
        if riskProf.isNaN {
            riskProf = allDataTradeStatistics.middleFactualProfitProcentRezalt()
        }
        let riskProfRez: Double = NSDecimalNumber(decimal: riskProf).doubleValue
        let riskProfRez2 = String(format: "%.2f", abs(riskProfRez))
        factualRiskProfit.text = "Соотношение риск профит\n(по графику): (1% к \(riskProfRez2)%) "
        factualRiskProfit.font = .systemFont(ofSize: 18, weight: .medium)
        changeCollorIsNumberInString(myUILabel: factualRiskProfit, fontSize: 26, collor: .systemYellow)
        factualRiskProfit.topAnchor.constraint(equalTo: factualMidleLossProcent.bottomAnchor, constant: 20).isActive = true
        factualRiskProfit.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
        factualRiskProfit.trailingAnchor.constraint(equalTo: viewCardTwo.trailingAnchor, constant: -10).isActive = true
        
        // соотношение риска и профита по доходности
       let factualRiskProfit2 = fabricLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardTwo)
        var riskProf2 = allDataTradeStatistics.middleRezaltAllProfitDeals() / allDataTradeStatistics.middleRezaltAllLossDeals()
        if riskProf2.isNaN {
            riskProf2 = allDataTradeStatistics.middleRezaltAllProfitDeals()
        }
        let riskProf3: Double = NSDecimalNumber(decimal: riskProf2).doubleValue
        let riskProf4 = String(format: "%.2f", abs(riskProf3))
        factualRiskProfit2.text = "Соотношение риск профит\n(по доходам / убыткам):(1($) к \(riskProf4)($) "
        factualRiskProfit2.font = .systemFont(ofSize: 18, weight: .medium)
        changeCollorIsNumberInString(myUILabel: factualRiskProfit2, fontSize: 26, collor: .systemYellow)
        factualRiskProfit2.topAnchor.constraint(equalTo: factualRiskProfit.bottomAnchor, constant: 20).isActive = true
        factualRiskProfit2.leadingAnchor.constraint(equalTo: viewCardTwo.leadingAnchor, constant: 10).isActive = true
        factualRiskProfit2.trailingAnchor.constraint(equalTo: viewCardTwo.trailingAnchor, constant: -10).isActive = true
    }

    
    //MARK: КАРТОЧКА 3
    private func  contentViewCardTree(){
        //фоновая карточка 3
        contentOfscrollView.addSubview(viewCardTree)
        viewCardTree.translatesAutoresizingMaskIntoConstraints = false
        viewCardTree.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 0.2)
        viewCardTree.layer.cornerRadius = 15
        viewCardTree.topAnchor.constraint(equalTo: viewCardTwo.bottomAnchor, constant: 50).isActive = true
        viewCardTree.leadingAnchor.constraint(equalTo: contentOfscrollView.leadingAnchor, constant: 10).isActive = true
        viewCardTree.trailingAnchor.constraint(equalTo: contentOfscrollView.trailingAnchor, constant: -10).isActive = true
        viewCardTree.heightAnchor.constraint(equalToConstant: 530).isActive = true
  
        // анализ рисков
        let RiskAnalisLabel = fabricLabel.fabricLabelForStatistiks(addSubview: viewCardTree)
        RiskAnalisLabel.text = "АНАЛИЗ РИСКОВ"
        RiskAnalisLabel.topAnchor.constraint(equalTo: viewCardTree.topAnchor, constant: 0).isActive = true

        
        //фон под расчетный риск слева
        let viewLeft = UIView()
        viewLeft.translatesAutoresizingMaskIntoConstraints = false
        viewCardTree.addSubview(viewLeft)
        viewLeft.backgroundColor = .white.withAlphaComponent(0.1)
        viewLeft.layer.cornerRadius = 10
        viewLeft.topAnchor.constraint(equalTo: RiskAnalisLabel.bottomAnchor, constant: 20).isActive = true
        viewLeft.leadingAnchor.constraint(equalTo: viewCardTree.leadingAnchor, constant: 10).isActive = true
        viewLeft.widthAnchor.constraint(equalToConstant: 180).isActive = true
        viewLeft.heightAnchor.constraint(equalToConstant: 165).isActive = true
        
        //фон под фактический риск справа
        let viewRight = UIView()
        viewRight.translatesAutoresizingMaskIntoConstraints = false
        viewCardTree.addSubview(viewRight)
        viewRight.backgroundColor = .white.withAlphaComponent(0.1)
        viewRight.layer.cornerRadius = 10
        viewRight.topAnchor.constraint(equalTo: RiskAnalisLabel.bottomAnchor, constant: 20).isActive = true
        viewRight.trailingAnchor.constraint(equalTo: viewCardTree.trailingAnchor, constant: -10).isActive = true
        viewRight.widthAnchor.constraint(equalToConstant: 180).isActive = true
        viewRight.heightAnchor.constraint(equalToConstant: 165).isActive = true
                 
        // лейбл средний расчетный риск
        viewCardTree.addSubview(midleCountTheoryRiskLabel)
        midleCountTheoryRiskLabel.translatesAutoresizingMaskIntoConstraints = false
        midleCountTheoryRiskLabel.text = "Средний\nрасчетный\n(stop-loss)"
        midleCountTheoryRiskLabel.textAlignment = .center
        midleCountTheoryRiskLabel.textColor = .white
        midleCountTheoryRiskLabel.numberOfLines = 0
        midleCountTheoryRiskLabel.font = .systemFont(ofSize: 22, weight: .medium)
        midleCountTheoryRiskLabel.topAnchor.constraint(equalTo: viewLeft.topAnchor, constant: 5).isActive = true
        midleCountTheoryRiskLabel.centerXAnchor.constraint(equalTo: viewLeft.centerXAnchor).isActive = true
        
        //значение лейбл средний расчетный риск
        viewCardTree.addSubview(midleCountTheoryRiskValue)
        midleCountTheoryRiskValue.translatesAutoresizingMaskIntoConstraints = false
        let mirez101 = allDataTradeStatistics.middleTheoryRisk()
        let mirez202: Double = NSDecimalNumber(decimal: mirez101).doubleValue
        let mirez303 = String(format: "%.2f", mirez202)
        midleCountTheoryRiskValue.text = "\(mirez303)" + "%" // Средний расчетный риск в сделке
        midleCountTheoryRiskValue.textAlignment = .center
        midleCountTheoryRiskValue.textColor = .systemYellow
        midleCountTheoryRiskValue.numberOfLines = 0
        midleCountTheoryRiskValue.font = .systemFont(ofSize: 30, weight: .medium)
        midleCountTheoryRiskValue.bottomAnchor.constraint(equalTo: viewLeft.bottomAnchor, constant: -10).isActive = true
        midleCountTheoryRiskValue.centerXAnchor.constraint(equalTo: viewLeft.centerXAnchor).isActive = true
        
        // лейбл средний фактический риск
        viewCardTree.addSubview(midleCountFactualRiskLabel)
        midleCountFactualRiskLabel.translatesAutoresizingMaskIntoConstraints = false
        midleCountFactualRiskLabel.text = "Средний\nфактический\nриск в сделке\n "
        midleCountFactualRiskLabel.textAlignment = .center
        midleCountFactualRiskLabel.textColor = .white
        midleCountFactualRiskLabel.numberOfLines = 0
        midleCountFactualRiskLabel.font = .systemFont(ofSize: 22, weight: .medium)
        midleCountFactualRiskLabel.topAnchor.constraint(equalTo: viewRight.topAnchor, constant: 5).isActive = true
        midleCountFactualRiskLabel.centerXAnchor.constraint(equalTo: viewRight.centerXAnchor).isActive = true
        
        //значение лейбл средний фактический риск
        viewCardTree.addSubview(midleCountFactualRiskValue)
        midleCountFactualRiskValue.translatesAutoresizingMaskIntoConstraints = false
        let mirez11 = allDataTradeStatistics.middleFactualLossProcentRezalt()
        let mirez22: Double = NSDecimalNumber(decimal: mirez11).doubleValue
        let mirez33 = String(format: "%.2f", mirez22)
        midleCountFactualRiskValue.text = "\(mirez33)" + "%" // Средний n фактический риск в сделке"
        midleCountFactualRiskValue.textAlignment = .center
        midleCountFactualRiskValue.textColor = .systemYellow
        midleCountFactualRiskValue.numberOfLines = 0
        midleCountFactualRiskValue.font = .systemFont(ofSize: 30, weight: .medium)
        midleCountFactualRiskValue.bottomAnchor.constraint(equalTo: viewRight.bottomAnchor, constant: -10).isActive = true
        midleCountFactualRiskValue.centerXAnchor.constraint(equalTo: viewRight.centerXAnchor).isActive = true
        
        //вью желтый круг
        let yellowView = UIView()
        yellowView.translatesAutoresizingMaskIntoConstraints = false
        yellowView.backgroundColor = .systemYellow
        viewCardTree.addSubview(yellowView)
        yellowView.layer.cornerRadius = 12.5
        yellowView.leadingAnchor.constraint(equalTo: viewLeft.leadingAnchor, constant: 0).isActive = true
        yellowView.topAnchor.constraint(equalTo: viewLeft.bottomAnchor, constant: 35).isActive = true
        yellowView.heightAnchor.constraint(equalToConstant: 25).isActive = true
        yellowView.widthAnchor.constraint(equalToConstant: 25).isActive = true
        
        
        // лейбл
        let LabelOverStateRisk = UILabel()
        viewCardTree.addSubview(LabelOverStateRisk)
        LabelOverStateRisk.translatesAutoresizingMaskIntoConstraints = false
        countDealOverStateRisk = "\(allDataTradeStatistics.countDealIncreaseTheoryRisk())"
        LabelOverStateRisk.text = "Вы превысили расчетный риск\nв " + countDealOverStateRisk + " сделках из " + "\(allDataTradeStatistics.allCounDeal())" + " всего"
        LabelOverStateRisk.textAlignment = .left
        LabelOverStateRisk.textColor = .white
        LabelOverStateRisk.numberOfLines = 3
        LabelOverStateRisk.font = .systemFont(ofSize: 20, weight: .medium)
        changeCollorIsNumberInString(myUILabel: LabelOverStateRisk, fontSize: 22, collor: .systemYellow)
        LabelOverStateRisk.centerYAnchor.constraint(equalTo: yellowView.centerYAnchor).isActive = true
        LabelOverStateRisk.leadingAnchor.constraint(equalTo: yellowView.trailingAnchor, constant: 10).isActive = true
        
        //вью зеленый круг
        let greenView = UIView()
        greenView.translatesAutoresizingMaskIntoConstraints = false
        greenView.backgroundColor = .systemGreen
        viewCardTree.addSubview(greenView)
        greenView.layer.cornerRadius = 12.5
        greenView.leadingAnchor.constraint(equalTo: viewLeft.leadingAnchor, constant: 0).isActive = true
        greenView.topAnchor.constraint(equalTo: yellowView.bottomAnchor, constant: 35).isActive = true
        greenView.heightAnchor.constraint(equalToConstant: 25).isActive = true
        greenView.widthAnchor.constraint(equalToConstant: 25).isActive = true
        
        // рачетный средний убыток в сделке
        let LabelMidleLossTheoryValue = UILabel()
        viewCardTree.addSubview(LabelMidleLossTheoryValue)
        LabelMidleLossTheoryValue.translatesAutoresizingMaskIntoConstraints = false
        midleLossTheory = "\(allDataTradeStatistics.middleRezaltAllLossTheoryDeals())"
        LabelMidleLossTheoryValue.text = "Фактический средний убыток\nв сделке: " + valueMidleLoss
        LabelMidleLossTheoryValue.textAlignment = .left
        LabelMidleLossTheoryValue.textColor = .white
        LabelMidleLossTheoryValue.numberOfLines = 3
        LabelMidleLossTheoryValue.font = .systemFont(ofSize: 20, weight: .medium)
        changeCollorIsNumberInString(myUILabel: LabelMidleLossTheoryValue, fontSize: 22, collor: .systemYellow)
        LabelMidleLossTheoryValue.centerYAnchor.constraint(equalTo: greenView.centerYAnchor).isActive = true
        LabelMidleLossTheoryValue.leadingAnchor.constraint(equalTo: greenView.trailingAnchor, constant: 10).isActive = true
        
        //вью зеленый 2 круг
        let greenView2 = UIView()
        greenView2.translatesAutoresizingMaskIntoConstraints = false
        greenView2.backgroundColor = .systemGreen
        viewCardTree.addSubview(greenView2)
        greenView2.layer.cornerRadius = 12.5
        greenView2.leadingAnchor.constraint(equalTo: viewLeft.leadingAnchor, constant: 0).isActive = true
        greenView2.topAnchor.constraint(equalTo: greenView.bottomAnchor, constant: 35).isActive = true
        greenView2.heightAnchor.constraint(equalToConstant: 25).isActive = true
        greenView2.widthAnchor.constraint(equalToConstant: 25).isActive = true
        
        // фактический средний убыток в сделке
        let LabelMidleLossFactualValue = UILabel()
        viewCardTree.addSubview(LabelMidleLossFactualValue)
        LabelMidleLossFactualValue.translatesAutoresizingMaskIntoConstraints = false
        let mirez1 = allDataTradeStatistics.middleRezaltAllLossTheoryDeals()
        
        let mirez2: Double = NSDecimalNumber(decimal: mirez1).doubleValue

        let mirez3 = String(format: "%.1f", mirez2)
        
        LabelMidleLossFactualValue.text = "Расчетный средний убыток\nв сделке (stop-loss): " + "\(mirez3)"
        LabelMidleLossFactualValue.textAlignment = .left
        LabelMidleLossFactualValue.textColor = .white
        LabelMidleLossFactualValue.numberOfLines = 3
        LabelMidleLossFactualValue.font = .systemFont(ofSize: 20, weight: .medium)
        changeCollorIsNumberInString(myUILabel: LabelMidleLossFactualValue, fontSize: 22, collor: .systemYellow)
        LabelMidleLossFactualValue.centerYAnchor.constraint(equalTo: greenView2.centerYAnchor).isActive = true
        LabelMidleLossFactualValue.leadingAnchor.constraint(equalTo: greenView2.trailingAnchor, constant: 10).isActive = true
        
        //фон под итог анализа рисков
        let viewBottom = UIView()
        viewBottom.translatesAutoresizingMaskIntoConstraints = false
        viewCardTree.addSubview(viewBottom)
        viewBottom.backgroundColor = .white.withAlphaComponent(0.1)
        viewBottom.layer.cornerRadius = 10
        viewBottom.topAnchor.constraint(equalTo: greenView2.bottomAnchor, constant: 30).isActive = true
        viewBottom.leadingAnchor.constraint(equalTo: viewCardTree.leadingAnchor, constant: 10).isActive = true
        viewBottom.trailingAnchor.constraint(equalTo: viewCardTree.trailingAnchor, constant: -10).isActive = true
        viewBottom.heightAnchor.constraint(equalToConstant: 100).isActive = true
        
        // рачетный средний убыток в сделке
        let LabelRezaltRisk = UILabel()
        viewCardTree.addSubview(LabelRezaltRisk)
        LabelRezaltRisk.translatesAutoresizingMaskIntoConstraints = false
        LabelRezaltRisk.text = "Вы бы могли сэкономить: " + "\(allDataTradeStatistics.summaWhenExceedingTheoryRisk())" + " $\nесли бы не привышали\nрасчетный риск в " + "\(allDataTradeStatistics.countDealIncreaseTheoryRisk())" + " сделках"
        LabelRezaltRisk.textAlignment = .left
        LabelRezaltRisk.textColor = .white
        LabelRezaltRisk.numberOfLines = 3
        LabelRezaltRisk.font = .systemFont(ofSize: 20, weight: .medium)
        changeCollorIsNumberInString(myUILabel: LabelRezaltRisk, fontSize: 24, collor: .systemYellow)
        LabelRezaltRisk.topAnchor.constraint(equalTo: viewBottom.topAnchor, constant: 10).isActive = true
        LabelRezaltRisk.leadingAnchor.constraint(equalTo: viewBottom.leadingAnchor, constant: 10).isActive = true
        
    }
    
    
    //MARK: КАРТОЧКА 4
    private func  contentViewCardFour(){
        //фоновая карточка 4
        contentOfscrollView.addSubview(viewCardFour)
        viewCardFour.translatesAutoresizingMaskIntoConstraints = false
        viewCardFour.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 0.2)
        viewCardFour.layer.cornerRadius = 15
        viewCardFour.topAnchor.constraint(equalTo: viewCardTree.bottomAnchor, constant: 50).isActive = true
        viewCardFour.leadingAnchor.constraint(equalTo: contentOfscrollView.leadingAnchor, constant: 10).isActive = true
        viewCardFour.trailingAnchor.constraint(equalTo: contentOfscrollView.trailingAnchor, constant: -10).isActive = true
        viewCardFour.heightAnchor.constraint(equalToConstant: 610).isActive = true
        
        //лейбл топ "УПУЩЕННАЯ ПРИБЫЛЬ\nПРОСАДКИ"
        let drawDownAnalisLabel = fabricLabel.fabricLabelForStatistiks(addSubview: viewCardFour)
        drawDownAnalisLabel.text = "ПРОСАДКИ ПО ГРАФИКУ"
        drawDownAnalisLabel.topAnchor.constraint(equalTo: viewCardFour.topAnchor, constant: 0).isActive = true

        
        //лейбл средняя допущенная просадка
        var labelDrowDown = UILabel()
        labelDrowDown = fabricLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardFour)
        labelDrowDown.text = "Cредняя допущенная просадка"
        labelDrowDown.font = .systemFont(ofSize: 18, weight: .medium)
        labelDrowDown.topAnchor.constraint(equalTo: drawDownAnalisLabel.bottomAnchor, constant: 10).isActive = true
        labelDrowDown.leadingAnchor.constraint(equalTo: viewCardFour.leadingAnchor, constant: 10).isActive = true
        
        //колонна 1
        let towerDrowDown2  = UIView()
        viewCardFour.addSubview(towerDrowDown2)
        towerDrowDown2.translatesAutoresizingMaskIntoConstraints = false
        towerDrowDown2.backgroundColor = .systemMint.withAlphaComponent(0.1)
        towerDrowDown2.layer.cornerRadius = 5
        towerDrowDown2.topAnchor.constraint(equalTo: labelDrowDown.bottomAnchor, constant: 5).isActive = true
        towerDrowDown2.leadingAnchor.constraint(equalTo: viewCardFour.leadingAnchor, constant: 10).isActive = true
        towerDrowDown2.trailingAnchor.constraint(equalTo: viewCardFour.trailingAnchor, constant: -10).isActive = true
        towerDrowDown2.heightAnchor.constraint(equalToConstant: 25).isActive = true
        
        towerDrowDown2.addSubview(towerDrowDown)
        towerDrowDown.translatesAutoresizingMaskIntoConstraints = false
        towerDrowDown.backgroundColor = .systemMint
        towerDrowDown.layer.cornerRadius = 5
        towerDrowDown.topAnchor.constraint(equalTo: labelDrowDown.bottomAnchor, constant: 5).isActive = true
        towerDrowDown.leadingAnchor.constraint(equalTo: viewCardFour.leadingAnchor, constant: 10).isActive = true
        towerDrowDown.widthAnchor.constraint(equalToConstant: 10).isActive = true // valueDrowDown
        towerDrowDown.heightAnchor.constraint(equalToConstant: 25).isActive = true
                
        //лейбл средний фактический убыток
        var labelDrowDownFactualLabel = UILabel()
        labelDrowDownFactualLabel = fabricLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardFour)
        labelDrowDownFactualLabel.text = "Cредний фактический убыток"
        labelDrowDownFactualLabel.font = .systemFont(ofSize: 18, weight: .medium)
        labelDrowDownFactualLabel.topAnchor.constraint(equalTo: towerDrowDown.bottomAnchor, constant: 10).isActive = true
        labelDrowDownFactualLabel.leadingAnchor.constraint(equalTo: viewCardFour.leadingAnchor, constant: 10).isActive = true
        
        
        // колонна 2
        let towerDrowDownFactual2 = UIView()
        viewCardFour.addSubview(towerDrowDownFactual2)
        towerDrowDownFactual2.translatesAutoresizingMaskIntoConstraints = false
        towerDrowDownFactual2.backgroundColor = .systemMint.withAlphaComponent(0.1)
        towerDrowDownFactual2.layer.cornerRadius = 5
        towerDrowDownFactual2.topAnchor.constraint(equalTo: labelDrowDownFactualLabel.bottomAnchor, constant: 5).isActive = true
        towerDrowDownFactual2.leadingAnchor.constraint(equalTo: viewCardFour.leadingAnchor, constant: 10).isActive = true
        towerDrowDownFactual2.trailingAnchor.constraint(equalTo: viewCardFour.trailingAnchor, constant: -10).isActive = true
        towerDrowDownFactual2.heightAnchor.constraint(equalToConstant: 25).isActive = true
        
        towerDrowDownFactual2.addSubview(towerDrowDownFactual)
        towerDrowDownFactual.translatesAutoresizingMaskIntoConstraints = false
        towerDrowDownFactual.backgroundColor = .systemMint
        towerDrowDownFactual.layer.cornerRadius = 5
        towerDrowDownFactual.topAnchor.constraint(equalTo: labelDrowDownFactualLabel.bottomAnchor, constant: 5).isActive = true
        towerDrowDownFactual.leadingAnchor.constraint(equalTo: viewCardFour.leadingAnchor, constant: 10).isActive = true
        towerDrowDownFactual.widthAnchor.constraint(equalToConstant: 10).isActive = true  // valueDrowDownFactualLabel
        towerDrowDownFactual.heightAnchor.constraint(equalToConstant: 25).isActive = true
        
        //лейбл средний расчетный убыток
        var labelDrowDownTheoryLabel = UILabel()
        labelDrowDownTheoryLabel = fabricLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardFour)
        labelDrowDownTheoryLabel.text = "Cредний расчетный убыток (Stop-loss)"
        labelDrowDownTheoryLabel.font = .systemFont(ofSize: 18, weight: .medium)
        labelDrowDownTheoryLabel.topAnchor.constraint(equalTo: towerDrowDownFactual.bottomAnchor, constant: 10).isActive = true
        labelDrowDownTheoryLabel.leadingAnchor.constraint(equalTo: viewCardFour.leadingAnchor, constant: 10).isActive = true
        
        // колонна 3
        let towerDrowDownTheory2 = UIView()
        viewCardFour.addSubview(towerDrowDownTheory2)
        towerDrowDownTheory2.translatesAutoresizingMaskIntoConstraints = false
        towerDrowDownTheory2.backgroundColor = .systemMint.withAlphaComponent(0.1)
        towerDrowDownTheory2.layer.cornerRadius = 5
        towerDrowDownTheory2.topAnchor.constraint(equalTo: labelDrowDownTheoryLabel.bottomAnchor, constant: 5).isActive = true
        towerDrowDownTheory2.leadingAnchor.constraint(equalTo: viewCardFour.leadingAnchor, constant: 10).isActive = true
        towerDrowDownTheory2.trailingAnchor.constraint(equalTo: viewCardFour.trailingAnchor, constant: -10).isActive = true
        towerDrowDownTheory2.heightAnchor.constraint(equalToConstant: 25).isActive = true
        
        towerDrowDownTheory2.addSubview(towerDrowDownTheory)
        towerDrowDownTheory.translatesAutoresizingMaskIntoConstraints = false
        towerDrowDownTheory.backgroundColor = .systemMint
        towerDrowDownTheory.layer.cornerRadius = 5
        towerDrowDownTheory.topAnchor.constraint(equalTo: labelDrowDownTheoryLabel.bottomAnchor, constant: 5).isActive = true
        towerDrowDownTheory.leadingAnchor.constraint(equalTo: viewCardFour.leadingAnchor, constant: 10).isActive = true
        towerDrowDownTheory.widthAnchor.constraint(equalToConstant: 10).isActive = true // valueDrowDownTheoryLabel
        towerDrowDownTheory.heightAnchor.constraint(equalToConstant: 25).isActive = true
        
        //лейбл средняя допущенная просадка - value
        labelDrowDown2 = fabricLabel.fabricLabelForStatistiks(addSubview: towerDrowDown)
        let rez =   (allDataTradeStatistics.middleFactualLossProcentRezalt()) - abs(allDataTradeStatistics.middleDrawDownRisk())
        let rez2: Double = NSDecimalNumber(decimal: rez).doubleValue
        let rez212 = String(format: "%.1f", rez2)
        labelDrowDown2.text = "\(rez212)" + "%" // просадка средняя
        labelDrowDown2.centerXAnchor.constraint(equalTo: towerDrowDown.centerXAnchor).isActive = true
        labelDrowDown2.centerYAnchor.constraint(equalTo: towerDrowDown.centerYAnchor).isActive = true

        
        //лейбл средний фактический убыток - value
        let rez22 = allDataTradeStatistics.middleFactualLossProcentRezalt()
        let rez24: Double = NSDecimalNumber(decimal: rez22).doubleValue
        let rez2222 = String(format: "%.1f", rez24)
        labelDrowDownFactualLabel2 = fabricLabel.fabricLabelForStatistiks(addSubview: towerDrowDownFactual)
        labelDrowDownFactualLabel2.text = "\(rez2222)" + "%"
        labelDrowDownFactualLabel2.centerXAnchor.constraint(equalTo: towerDrowDownFactual.centerXAnchor).isActive = true
        labelDrowDownFactualLabel2.centerYAnchor.constraint(equalTo: towerDrowDownFactual.centerYAnchor).isActive = true
   
        
        //лейбл средний расчетный убыток - value
        let rez3 = allDataTradeStatistics.middleTheoryRisk()
        let rez33: Double = NSDecimalNumber(decimal: rez3).doubleValue
        let rez333 = String(format: "%.1f", rez33)
        labelDrowDownTheoryLabel2 = fabricLabel.fabricLabelForStatistiks(addSubview: towerDrowDownTheory)
        labelDrowDownTheoryLabel2.text = "\(rez333)" + "%"
        labelDrowDownTheoryLabel2.centerXAnchor.constraint(equalTo: towerDrowDownTheory.centerXAnchor).isActive = true
        labelDrowDownTheoryLabel2.centerYAnchor.constraint(equalTo: towerDrowDownTheory.centerYAnchor).isActive = true
  
        
        var labelTextCard4 = UILabel()
        labelTextCard4 = fabricLabel.fabricLabelForStatistiksDiscription(addSubview: viewCardFour)
        labelTextCard4.numberOfLines = 20
        labelTextCard4.layer.cornerRadius = 5
        labelTextCard4.clipsToBounds = true
        labelTextCard4.textAlignment = .left
        labelTextCard4.backgroundColor = .white.withAlphaComponent(0.1)
        labelTextCard4.font = .systemFont(ofSize: 18, weight: .medium)
        labelTextCard4.topAnchor.constraint(equalTo: towerDrowDownTheory.bottomAnchor, constant: 25).isActive = true
        labelTextCard4.leadingAnchor.constraint(equalTo: viewCardFour.leadingAnchor, constant: 10).isActive = true
        labelTextCard4.trailingAnchor.constraint(equalTo: viewCardFour.trailingAnchor, constant: -10).isActive = true
        labelTextCard4.text = "◯ Просадка и фактический убыток не должны превышать ”средний расчетный убыток.”\n\n◯ Если просадка и фактический убыток больше среднего расчетного убытка - это означает, что Вы не используете стоп-лосс, что может привести к потери депозита.\n\n◯ Если допущенная просадка сильно больше расчетного убытка, значит, вероятно, нужно пересмотреть точки входа и использовать stop-loss.\n\n     (* без учета проскальзывания)"
        
        

        
        
    }
    
    //MARK: КАРТОЧКА 5
    private func  contentViewCardFive(){
        //фоновая карточка 5
        let cardFive = UIView()
        contentOfscrollView.addSubview(cardFive)
        cardFive.translatesAutoresizingMaskIntoConstraints = false
        cardFive.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 0.2)
        cardFive.layer.cornerRadius = 15
        cardFive.topAnchor.constraint(equalTo: viewCardFour.bottomAnchor, constant: 50).isActive = true
        cardFive.leadingAnchor.constraint(equalTo: contentOfscrollView.leadingAnchor, constant: 10).isActive = true
        cardFive.trailingAnchor.constraint(equalTo: contentOfscrollView.trailingAnchor, constant: -10).isActive = true
        cardFive.heightAnchor.constraint(equalToConstant: 530).isActive = true
        
        //лейбл топ "УПУЩЕННАЯ ПРИБЫЛЬ"
        let drawUpAnalisLabel = fabricLabel.fabricLabelForStatistiks(addSubview: cardFive)
        drawUpAnalisLabel.text = "УПУЩЕННАЯ ПРИБЫЛЬ\nПО ГРАФИКУ"
        drawUpAnalisLabel.topAnchor.constraint(equalTo: cardFive.topAnchor, constant: 0).isActive = true

        //лейбл средняя упущенная прибыль
        var labelDrowUp = UILabel()
        labelDrowUp = fabricLabel.fabricLabelForStatistiksDiscription(addSubview: cardFive)
        labelDrowUp.text = "Cредняя незафиксированная прибыль"
        labelDrowUp.font = .systemFont(ofSize: 18, weight: .medium)
        labelDrowUp.topAnchor.constraint(equalTo: drawUpAnalisLabel.bottomAnchor, constant: 10).isActive = true
        labelDrowUp.leadingAnchor.constraint(equalTo: cardFive.leadingAnchor, constant: 10).isActive = true
        
        let towerDrowUp2 = UIView()
        cardFive.addSubview(towerDrowUp2)
        towerDrowUp2.translatesAutoresizingMaskIntoConstraints = false
        towerDrowUp2.backgroundColor = .systemMint.withAlphaComponent(0.1)
        towerDrowUp2.layer.cornerRadius = 5
        towerDrowUp2.topAnchor.constraint(equalTo: labelDrowUp.bottomAnchor, constant: 5).isActive = true
        towerDrowUp2.leadingAnchor.constraint(equalTo: cardFive.leadingAnchor, constant: 10).isActive = true
        towerDrowUp2.trailingAnchor.constraint(equalTo: cardFive.trailingAnchor, constant: -10).isActive = true
        towerDrowUp2.heightAnchor.constraint(equalToConstant: 25).isActive = true
        
        //колонна 1 упущенная прибыль
        towerDrowUp2.addSubview(towerDrowUp)
        towerDrowUp.translatesAutoresizingMaskIntoConstraints = false
        towerDrowUp.backgroundColor = .systemMint
        towerDrowUp.layer.cornerRadius = 5
        towerDrowUp.topAnchor.constraint(equalTo: labelDrowUp.bottomAnchor, constant: 5).isActive = true
        towerDrowUp.leadingAnchor.constraint(equalTo: cardFive.leadingAnchor, constant: 10).isActive = true
        towerDrowUp.widthAnchor.constraint(equalToConstant: 10).isActive = true //
        towerDrowUp.heightAnchor.constraint(equalToConstant: 25).isActive = true
        
        // упущенная прибыль - value
        labelDrowUp2 = fabricLabel.fabricLabelForStatistiks(addSubview: towerDrowUp)
        labelDrowUp2.numberOfLines = 1
        let rezelt1 = allDataTradeStatistics.middleDrawDownProfit()
        let rezalt2: Double = NSDecimalNumber(decimal: rezelt1).doubleValue
        let rezalt3 = String(format: "%.1f", rezalt2)

        labelDrowUp2.text = "\(rezalt3)" + "%" // упущенная
 
        labelDrowUp2.centerXAnchor.constraint(equalTo: towerDrowUp.centerXAnchor).isActive = true
        labelDrowUp2.centerYAnchor.constraint(equalTo: towerDrowUp.centerYAnchor).isActive = true
      
   
        
        //лейбл средняя фактическая прибыль
        var labelFactualDrowUp = UILabel()
        labelFactualDrowUp = fabricLabel.fabricLabelForStatistiksDiscription(addSubview: cardFive)
        labelFactualDrowUp.text = "Cредняя фактическая прибыль"
        labelFactualDrowUp.font = .systemFont(ofSize: 18, weight: .medium)
        labelFactualDrowUp.topAnchor.constraint(equalTo: towerDrowUp.bottomAnchor, constant: 10).isActive = true
        labelFactualDrowUp.leadingAnchor.constraint(equalTo: cardFive.leadingAnchor, constant: 10).isActive = true
        
        let towerFactualDrowUp2 = UIView()
        cardFive.addSubview(towerFactualDrowUp2)
        towerFactualDrowUp2.translatesAutoresizingMaskIntoConstraints = false
        towerFactualDrowUp2.backgroundColor = .systemMint.withAlphaComponent(0.1)
        towerFactualDrowUp2.layer.cornerRadius = 5
        towerFactualDrowUp2.topAnchor.constraint(equalTo: labelFactualDrowUp.bottomAnchor, constant: 5).isActive = true
        towerFactualDrowUp2.leadingAnchor.constraint(equalTo: cardFive.leadingAnchor, constant: 10).isActive = true
        towerFactualDrowUp2.trailingAnchor.constraint(equalTo: cardFive.trailingAnchor, constant: -10).isActive = true //
        towerFactualDrowUp2.heightAnchor.constraint(equalToConstant: 25).isActive = true
        
        
        //колонна 2 фактическая прибыль
        towerFactualDrowUp2.addSubview(towerFactualDrowUp)
        towerFactualDrowUp.translatesAutoresizingMaskIntoConstraints = false
        towerFactualDrowUp.backgroundColor = .systemMint
        towerFactualDrowUp.layer.cornerRadius = 5
        towerFactualDrowUp.topAnchor.constraint(equalTo: labelFactualDrowUp.bottomAnchor, constant: 5).isActive = true
        towerFactualDrowUp.leadingAnchor.constraint(equalTo: cardFive.leadingAnchor, constant: 10).isActive = true
        towerFactualDrowUp.widthAnchor.constraint(equalToConstant: 10).isActive = true //
        towerFactualDrowUp.heightAnchor.constraint(equalToConstant: 25).isActive = true
        

        // фактическая прибыль - value
        labelFactualDrowUp2 = fabricLabel.fabricLabelForStatistiks(addSubview: towerFactualDrowUp)
        let rez50 = allDataTradeStatistics.middleFactualProfitProcentRezalt()
        let rez52: Double = NSDecimalNumber(decimal: rez50).doubleValue
        let rez53 = String(format: "%.1f", rez52)
        labelFactualDrowUp2.text = "\(rez53)" + "%" // фактическая
        labelFactualDrowUp2.centerXAnchor.constraint(equalTo: towerFactualDrowUp.centerXAnchor).isActive = true
        labelFactualDrowUp2.centerYAnchor.constraint(equalTo: towerFactualDrowUp.centerYAnchor).isActive = true
 
        
        //лейбл средняя расчетная прибыль
        
        var labelTheoryDrowUp = UILabel()
        labelTheoryDrowUp = fabricLabel.fabricLabelForStatistiksDiscription(addSubview: cardFive)
        labelTheoryDrowUp.text = "Cредняя расчетная прибыль\n(take-profit)"
        labelTheoryDrowUp.font = .systemFont(ofSize: 18, weight: .medium)
        labelTheoryDrowUp.textAlignment = .left
        labelTheoryDrowUp.numberOfLines = 2
        labelTheoryDrowUp.topAnchor.constraint(equalTo: towerFactualDrowUp.bottomAnchor, constant: 10).isActive = true
        labelTheoryDrowUp.leadingAnchor.constraint(equalTo: cardFive.leadingAnchor, constant: 10).isActive = true
        
        //колонна 3 расчетная прибыль
        let towerTheoryDrowUp2 = UIView()
        cardFive.addSubview(towerTheoryDrowUp2)
        towerTheoryDrowUp2.translatesAutoresizingMaskIntoConstraints = false
        towerTheoryDrowUp2.backgroundColor = .systemMint.withAlphaComponent(0.1)
        towerTheoryDrowUp2.layer.cornerRadius = 5
        towerTheoryDrowUp2.topAnchor.constraint(equalTo: labelTheoryDrowUp.bottomAnchor, constant: 5).isActive = true
        towerTheoryDrowUp2.leadingAnchor.constraint(equalTo: cardFive.leadingAnchor, constant: 10).isActive = true
        towerTheoryDrowUp2.trailingAnchor.constraint(equalTo: cardFive.trailingAnchor, constant: -10).isActive = true
        towerTheoryDrowUp2.heightAnchor.constraint(equalToConstant: 25).isActive = true
        
        
        towerTheoryDrowUp2.addSubview(towerTheoryDrowUp)
        towerTheoryDrowUp.translatesAutoresizingMaskIntoConstraints = false
        towerTheoryDrowUp.backgroundColor = .systemMint
        towerTheoryDrowUp.layer.cornerRadius = 5
        towerTheoryDrowUp.topAnchor.constraint(equalTo: labelTheoryDrowUp.bottomAnchor, constant: 5).isActive = true
        towerTheoryDrowUp.leadingAnchor.constraint(equalTo: cardFive.leadingAnchor, constant: 10).isActive = true
        towerTheoryDrowUp.widthAnchor.constraint(equalToConstant: 10).isActive = true //
        towerTheoryDrowUp.heightAnchor.constraint(equalToConstant: 25).isActive = true
        
        // расчетная прибыль - value
        labelTheoryDrowUp2 = fabricLabel.fabricLabelForStatistiks(addSubview: towerTheoryDrowUp)
        let rez44 = allDataTradeStatistics.middleTakeProfit()
        let rez444: Double = NSDecimalNumber(decimal: rez44).doubleValue
        let rez4444 = String(format: "%.1f", rez444)
        labelTheoryDrowUp2.text = "\(rez4444)" + "%" // расчетная
        labelTheoryDrowUp2.centerXAnchor.constraint(equalTo: towerTheoryDrowUp.centerXAnchor).isActive = true
        labelTheoryDrowUp2.centerYAnchor.constraint(equalTo: towerTheoryDrowUp.centerYAnchor).isActive = true
  //      labelTheoryDrowUp2.isHidden = true
        
        var labelTextCard4 = UILabel()
        labelTextCard4 = fabricLabel.fabricLabelForStatistiksDiscription(addSubview: cardFive)
        labelTextCard4.numberOfLines = 20
        labelTextCard4.layer.cornerRadius = 5
        labelTextCard4.clipsToBounds = true
        labelTextCard4.textAlignment = .left
        labelTextCard4.backgroundColor = .white.withAlphaComponent(0.1)
        labelTextCard4.font = .systemFont(ofSize: 18, weight: .medium)
        labelTextCard4.topAnchor.constraint(equalTo: towerTheoryDrowUp.bottomAnchor, constant: 25).isActive = true
        labelTextCard4.leadingAnchor.constraint(equalTo: cardFive.leadingAnchor, constant: 10).isActive = true
        labelTextCard4.trailingAnchor.constraint(equalTo: cardFive.trailingAnchor, constant: -10).isActive = true
        labelTextCard4.text = "◯ Если фактическая прибыль меньше чем расчетная или упущенная прибыль, значит Вы или пересиживаете прибыль или закрываете позиицию слишком рано.”\n\n◯ Если незафиксированная прибыль сильно больше расчетной и фактической прибыли - значит, возможно, следует увеличить take-profit."

    }
    
}
    











    
extension RiskViewController {
    
  //MARK: для анимированного увеличения высоты колонны графика
    private func aniatedTowerChart(viewObject: UIView, size: CGFloat) {
        // Деактивируем текущее ограничение высоты
        if let heightConstraint = viewObject.constraints.first(where: { $0.firstAttribute == .height }) {
            heightConstraint.isActive = false
        }

        let newHeightConstraint = viewObject.heightAnchor.constraint(equalToConstant: size)
        newHeightConstraint.isActive = true
        // Анимация
        UIView.animate(withDuration: 1.5, delay: 0, animations: {
            // Обновляем layout
            self.view.layoutIfNeeded()
        })
    }
    
    //MARK: для анимированного увеличения ШИРИНЫ колонны графика
    func animatedLineChart2(viewObject: UIView, size: CGFloat, completion: (() -> Void)? = nil) {
        if let widthConstraint = viewObject.constraints.first(where: { $0.firstAttribute == .width }) {
            widthConstraint.isActive = false
        }
        let newWidthConstraint = viewObject.widthAnchor.constraint(equalToConstant: size)
        newWidthConstraint.isActive = true
        
        // Анимация
        UIView.animate(withDuration: 1.5, delay: 0, options: [], animations: {
            self.view.layoutIfNeeded()
        }, completion: { _ in
            // Вызов завершения, если он передан
            completion?()
        })
    }
    
}


extension RiskViewController {
    //MARK:  функция меняет все цифры в тексте UILabel на нужный шрифт и цвет
    func changeCollorIsNumberInString( myUILabel: UILabel, fontSize: CGFloat, collor:  UIColor  ) {
        if let text = myUILabel.text {
            let attributedString = NSMutableAttributedString(string: text)
            for (i, character) in text.enumerated() {
                // Проверяем, является ли символ цифрой
                if character.isNumber {
                    // Добавляем атрибут цвета для цифры
                    attributedString.addAttribute(.foregroundColor, value: collor, range: NSRange(location: i, length: 1))
                    
                    // Устанавливаем новый шрифт для цифры
                    let customFont = UIFont.boldSystemFont(ofSize: fontSize) // Замените на нужный вам шрифт и размер
                    attributedString.addAttribute(.font, value: customFont, range: NSRange(location: i, length: 1))
                }
            }
            // Устанавливаем атрибутированный текст в Label
            myUILabel.attributedText = attributedString
        }
    }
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
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    


