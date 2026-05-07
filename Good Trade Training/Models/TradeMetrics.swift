//
//  TradeMetrics.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 22.10.2024.
//

import Foundation
import DGCharts

public class AllDataTradeStatistics {
    
    static var allDataTradeStatistics = AllDataTradeStatistics()
    
    
    private let manager = CoreDataManager.shared // доступ к функциям по базе данных из кор
    
    private var main: MainTapeCell? // получил доступ к данным из базы данных
    
    
    //   private var arrayAllDataTradesDays: [String] = []
    //  private var countDayTradingClear: [String] = []
    //   private var arrayCountLossDeal: [Decimal] = []     // в нем все убыточные сделки
    // private var arrayCountPofitDeal: [Decimal] = []    // здесь все прибыльные сделки
    
    private let roundingBehavior = NSDecimalNumberHandler(
        roundingMode: .plain,
        scale: 1,
        raiseOnExactness: false,
        raiseOnOverflow: false,
        raiseOnUnderflow: false,
        raiseOnDivideByZero: false
    )
    
    //MARK:  ОБЩЕЕ ЧИСЛО АБСОЛЮТНО ВСЕХ СДЕЛОК
    public func allCounDeal() -> Int {
        let countAllDeal = String(manager.mainCell.count)
        return Int(countAllDeal) ?? 0
    }
    
    
    //MARK: КОЛЛИЧЕСТВО ВСЕХ ТОРГОВЫХ ДНЕЙ
    public  func  allTradingDays() -> Int {
        var arrayAllDataDeal: [Any] = []
        var arrayAllDataTradesDays: [String] = []
        var countDayTradingClear: [String] = []
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                let x = (manager.mainCell[i].data)
                arrayAllDataDeal.append(x ?? "")
                
            }
            for j in arrayAllDataDeal {
                let x = String(describing: j)
                let z = String(x.prefix(10))   // обрезал дату до формата  ["2024-12-14", "2024-12-14"]
                arrayAllDataTradesDays.append(z)
                
                for date in arrayAllDataTradesDays {     // фильтрафия только уникальные
                    if !countDayTradingClear.contains(date) {
                        countDayTradingClear.append(date)
                    }
                }
            }
            
            let countTraderDays = countDayTradingClear.count // число торговых дней в которых были сделки
            return  countTraderDays
        }
        return 0 // если сделок 0
    }
    
    //MARK: ОБЩАЯЯ ИТОГОВАЯ ПРИБЫЛЬ
    public  func  allProfit() -> Decimal {
        
        
        var summAllProfit: Decimal = 0
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue //хранит все прибыли всех сделок
                let h = convertStringInDecimal(myString: x)
                
                summAllProfit += h
                
            }
            summAllProfit = roundDecimal(summAllProfit)
            return summAllProfit
        }
        return 0 // на случай если сделок 0
    }
    
    //MARK: СРЕДНЯЯ ПРИБЫЛЬ В СДЕЛКЕ
    public  func  allMidlleProfit() -> Decimal {
        
        
        var summAllProfit: Decimal = 0
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue //хранит все прибыли всех сделок
                let h = convertStringInDecimal(myString: x)
                
                summAllProfit += h
            }
            let allDeal = manager.mainCell.count
            let midleProfit = summAllProfit / Decimal(allDeal)
            var rezalt = NSDecimalNumber(decimal: midleProfit).rounding(accordingToBehavior: nil).decimalValue
            
            rezalt = roundDecimal(rezalt)
            return   rezalt
        }
        return 0 // на случай если сделок 0
    }
    
    //MARK: СРЕДНЕЕ ЧИСЛО СДЕЛОК В СУТКИ
    public  func  allMidlleDealInDays() -> Int {
        var middleCountDealInDay = 0
        let allDradeDays = AllDataTradeStatistics.allDataTradeStatistics.allTradingDays()
        let allDealAllTime = AllDataTradeStatistics.allDataTradeStatistics.allCounDeal()
        if allDealAllTime != 0 {
            if allDradeDays != 0 {
                middleCountDealInDay =   allDealAllTime / allDradeDays
            } else {
                middleCountDealInDay = 0
            }
        } else {
            middleCountDealInDay = 0
        }
        
        return middleCountDealInDay
    }
    
    //MARK: СРЕДНИЙ ДОХОД В СУТКИ
    public  func  allMidlleProfitInDay() -> Int {
        
        let allDradeDays = AllDataTradeStatistics.allDataTradeStatistics.allTradingDays()
        let allDealAllTime = AllDataTradeStatistics.allDataTradeStatistics.allCounDeal()
        let middleCountDealInDay =   allDealAllTime / allDradeDays
        
        return middleCountDealInDay
    }
    
    
    //MARK: ВСЕГО ПРИБЫЛЬНЫХ СДЕЛОК
    public  func  allCountProfitDeal() -> Int {
        
        var arrayCountPofitDeal2: [Decimal] = []
        var allRezaltProfitDeal = 0
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue //хранит все прибыли всех сделок
                let h = convertStringInDecimal(myString: x)
                
                if h > 0 {
                    arrayCountPofitDeal2.append(h)
                }
            }
            allRezaltProfitDeal = arrayCountPofitDeal2.count
        }
        
        return allRezaltProfitDeal
    }
    
    //MARK: ВСЕГО УБЫТОЧНЫХ СДЕЛОК
    public  func  allCountLossDeal() -> Int {
        var arrayCountLossDeal: [Decimal] = []
        var allRezaltLossDeal = 0
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue //хранит все прибыли всех сделок
                let h = convertStringInDecimal(myString: x)
                
                if h < 0 {
                    arrayCountLossDeal.append(h)
                }
            }
            allRezaltLossDeal = arrayCountLossDeal.count
        }
        
        return allRezaltLossDeal
    }
    
    //MARK: СРЕДНИЙ РЕЗУЛЬТАТ ВСЕХ ПРИБЫЛЬНЫХ СДЕЛОК
    public  func  middleRezaltAllProfitDeals() -> Decimal {
        var arrayCountPofitDeal: [Decimal] = []
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue
                let h = convertStringInDecimal(myString: x)
                
                if h > 0 {
                    arrayCountPofitDeal.append(h)
                }
            }
            
        }
        
        var middleReazaltall: Decimal = 0
        if arrayCountPofitDeal.count != 0 {
            let rezaltSumm = arrayCountPofitDeal.reduce(0, +)
            middleReazaltall = rezaltSumm / Decimal(arrayCountPofitDeal.count)
        }
        middleReazaltall = roundDecimal(middleReazaltall)
        return middleReazaltall
    }
    
    
           
    //MARK: СРЕДНИЙ РЕЗУЛЬТАТ ВСЕХ УБЫТОЧНЫХ СДЕЛОК =   средний убыток в сделке
    public  func  middleRezaltAllLossDeals() -> Decimal {
        var arrayCountLossDeal: [Decimal] = []
        
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue
                let h = convertStringInDecimal(myString: x)
                
                if h < 0 {
                    arrayCountLossDeal.append(h)
                }
            }
            
        }
        var middleReazaltall: Decimal = 0
        if arrayCountLossDeal.count != 0 {
            let rezaltSumm = arrayCountLossDeal.reduce(0, +)
            middleReazaltall = rezaltSumm / Decimal(arrayCountLossDeal.count)
        }
        middleReazaltall = roundDecimal(middleReazaltall)
        if middleReazaltall.isNaN {
            middleReazaltall = 0.1
        }
        return middleReazaltall
    }
    
    //MARK: МАКСИМАЛЬНЫЙ ПОЛУЧЕННЫЙ ПРОФИТ
    public  func  maxLossAllTime() -> Decimal {
        var arrayCountProfitDeal: [Decimal] = []

        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue //хранит все прибыли всех сделок
  
                let h = convertStringInDecimal(myString: x)

                if h > 0 {
                    arrayCountProfitDeal.append(h)
                }
            }
            
        }

        var maxProfit3: Decimal = 0
        if arrayCountProfitDeal.count != 0 {
            maxProfit3 = arrayCountProfitDeal.max() ?? 0
        }
        
        maxProfit3 = roundDecimal(maxProfit3)
        return maxProfit3
    }
    
    //MARK: МАКСИМАЛЬНЫЙ ПОЛУЧЕННЫЙ  УБЫТОК
    public  func  maxProfitAllTime() -> Decimal {
        var arrayCountLossDeal: [Decimal] = []
        
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue //хранит все прибыли всех сделок
                
                let h = convertStringInDecimal(myString: x)
                
                if h < 0 {
                    arrayCountLossDeal.append(h)
                }
            }
            
        }
        var maxLoss: Decimal = 0
        if arrayCountLossDeal.count != 0 {
            maxLoss = arrayCountLossDeal.min() ?? 0
        }
        
        maxLoss = roundDecimal(maxLoss)
        
        return maxLoss
    }
    
    
    //MARK: создаю массив всех средних фактических процентов
    private  func  middleFactualProcentRezalt() -> [Decimal] {
        var arrayAllFactualProcentRezalt: [Decimal] = []
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                let x = manager.mainCell[i].factualRezaltProcent
                let h = convertStringInDecimal(myString: x)
                arrayAllFactualProcentRezalt.append(h)              // хранит все проценты из поля (фактический результат)
            }
        }
        return arrayAllFactualProcentRezalt
    }
    
    //MARK: средний фактический процент доходности всех сделок
    func  middleFactualProcentRezalt2() -> Decimal {
        var arrayAllFactualProcentRezalt: [Decimal] = []
        var rezalt: Decimal = 0
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                let x = manager.mainCell[i].factualRezaltProcent
                
                let h = convertStringInDecimal(myString: x)
                
                arrayAllFactualProcentRezalt.append(h)              // хранит все проценты из поля (фактический результат)
            }
        }
        let count = arrayAllFactualProcentRezalt.count
        let suum = arrayAllFactualProcentRezalt.reduce(0, +)
        
        print("suumsuumsuum = \(suum)")
        print("countcountcount = \(count)")
        
        rezalt = suum / Decimal(count)
        
        //   rezalt = roundDecimal(rezalt)
        
        return rezalt
    }
    
    //MARK: средний фактический процент профита (по графику)
    public  func middleFactualProfitProcentRezalt() -> Decimal {
        var rezalt: Decimal = 0
        var arraySumm: [Decimal] = []
        
        let allProcentRez = AllDataTradeStatistics.allDataTradeStatistics.middleFactualProcentRezalt() // хранит все проценты фактические
        
        if allProcentRez.count >= 1 {
            for i in allProcentRez {
                if i > 0 {
                    arraySumm.append(i) // содержит все положительные проценты сделок
                }
            }
        }
        let summ = arraySumm.reduce(0, +)
        let count = arraySumm.count
        if count > 0 {
            let rez = summ / Decimal(count)
            
            rezalt = rez
        }
        rezalt = roundDecimal(rezalt)
        return rezalt
    }
    
    //MARK: средний фактический размер депозита среди всех сделок
    public  func middleFactualDepozit() -> Decimal {
        
        var allDealVolume: [Decimal] = []
        var rezalt: Decimal = 0
        if manager.mainCell.count >= 1 {
            if manager.mainCell.count >= 1 {
                for i in 0...(manager.mainCell.count - 1) {
                    
                    let x = manager.mainCell[i].volumeEnterValue
                    
                    let h = convertStringInDecimal(myString: x)
                    allDealVolume.append(h)
                    
                    let summ = allDealVolume.reduce(0, +)
                    let count = allDealVolume.count
                    rezalt = summ / Decimal(count)
                }
            }
        }
        
        rezalt = roundDecimal(rezalt)
        if rezalt.isNaN {
            rezalt = 1
        }
        if rezalt <= 0 {
            rezalt = 1
        }
        return rezalt
    }
    
                
    //MARK: средний фактический процент убытка (по графику)
    public  func middleFactualLossProcentRezalt() -> Decimal {
        var rezalt: Decimal = 0
        var arraySumm: [Decimal] = []
        let allProcentRez = AllDataTradeStatistics.allDataTradeStatistics.middleFactualProcentRezalt() // абсолютно все значения процентов фактических всех сделок
        if allProcentRez.count >= 1 {
            for i in allProcentRez {
                if i < 0 {
                    arraySumm.append(i)  // содержит все отрицательные фактиеские проценты отрицательных сделок
                }
            }
        }
        let summ = arraySumm.reduce(0, +)
        let count = arraySumm.count
        if count > 0 {
            let rez = summ / Decimal(count)
            
            rezalt = rez
        }
   
        if rezalt.isNaN {
            rezalt = 0.1
        }
        return rezalt
    }
    
    
    
    //MARK: средний расчетный процент убытка
    public  func middleTheoryRisk() -> Decimal {
        var allProcentRisk: [Decimal] = []
        var rezalt: Decimal = 0
        if manager.mainCell.count >= 1 {
            if manager.mainCell.count >= 1 {
                for i in 0...(manager.mainCell.count - 1) {
                    
                    let x = manager.mainCell[i].riskProc
                    
                    let h = convertStringInDecimal(myString: x)
                    allProcentRisk.append(h)
                    
                    let summ = allProcentRisk.reduce(0, +)
                    let count = allProcentRisk.count
                    rezalt = summ / Decimal(count)
                }
            }
        }
        
 
        return rezalt
    }
    
    
    //MARK: число сделок в которых превышен расчетный риск
    public  func countDealIncreaseTheoryRisk() -> Int {
        var allProcentRisk: [Decimal] = []
        var allProcentRisk2: [Decimal] = []
        var finalRezalt = 0
        var negativDeal1: [Decimal] = []
        var negativDeal2: [Decimal] = []
        
        var rezaltCountIncreaseTheoryRisk: [Decimal] = []
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].riskProc                   //хранит все расчетные проценты всех сделок с учетом знака
                let myDecimal = convertStringInDecimal(myString: x)
                allProcentRisk.append(myDecimal)
                
                let x2 = manager.mainCell[i].factualRezaltProcent      //хранит все фактические проценты всех сделок с учетом знака
                let myDecimal2 = convertStringInDecimal(myString: x2)
                allProcentRisk2.append(myDecimal2)
            }
            if allProcentRisk.count != 0 {
                for i in allProcentRisk {
                    if i < 0 {
                        negativDeal1.append(i)             // хранит только отрицательные расчетные проценты
                    } else {
                        negativDeal1.append(0)
                    }
                }
            }
            
            if allProcentRisk2.count != 0 {
                for i in allProcentRisk2 {
                    if i < 0 {
                        negativDeal2.append(i)              // хранит только отрицательные фактические проценты
                    } else {
                        negativDeal2.append(0)
                    }
                }
            }
            
            for (index, value1) in negativDeal1.enumerated() {
                if index < negativDeal2.count { // индекс не выходит за пределы второго массива
                    let value2 = negativDeal2[index]
                    if value2 < value1 {
                        rezaltCountIncreaseTheoryRisk.append(value2)
                    }
                }
            }
            finalRezalt = rezaltCountIncreaseTheoryRisk.count  // число элементов - это число сделок в которых превышен расчетный риск
            
        }
        return finalRezalt
    }
    
                
    //MARK: СРЕДНИЙ РАСЧЕТНЫЙ УБЫТОК В СДЕЛКЕ
    public  func  middleRezaltAllLossTheoryDeals() -> Decimal {
        var arrayAllTheryLoss: [Decimal] = []
        var rezalt: Decimal = 1
        var summ: Decimal = 1
        var count: Int = 1
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].possibleLossValue                   //хранит все расчетные проценты всех сделок с учетом знака
                let myDecimal = convertStringInDecimal(myString: x)
                arrayAllTheryLoss.append(myDecimal)
            }
        }
        if arrayAllTheryLoss.count > 0 {
            summ = arrayAllTheryLoss.reduce(0, +)
            count = arrayAllTheryLoss.count
        } else {
            summ = 0
            count = 0
        }
        
        summ == 0 || count == 0  ? (rezalt = 0) : ( rezalt = summ / Decimal(count))
 
        return rezalt
    }
    
    
    
    //MARK: расчет вы бы могли съэкномить столько то при не превышении рисков расчетных
    
    public  func summaWhenExceedingTheoryRisk() -> Decimal {
        var allProcentRisk: [Decimal] = []
        var allProcentRisk2: [Decimal] = []
        var finalRezalt: Decimal = 0
        var negativDeal1: [Decimal] = []
        var negativDeal2: [Decimal] = []
        
        var rezaltCountIncreaseTheoryRisk: [Decimal] = []
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].possibleLossValue                   //хранит все расчетные Value всех сделок с учетом знака
                let myDecimal = convertStringInDecimal(myString: x)
                allProcentRisk.append(myDecimal)
                
                let x2 = manager.mainCell[i].factualRezaltValue                 //хранит все фактические Value всех сделок с учетом знака
                let myDecimal2 = convertStringInDecimal(myString: x2)
                allProcentRisk2.append(myDecimal2)
            }
            if allProcentRisk.count != 0 {
                for i in allProcentRisk {
                    if i < 0 {
                        negativDeal1.append(i)                                  // хранит только отрицательные расчетные проценты
                    } else {
                        negativDeal1.append(0)
                    }
                }
            }
            
            if allProcentRisk2.count != 0 {
                for i in allProcentRisk2 {
                    if i < 0 {
                        negativDeal2.append(i)                                  // хранит только отрицательные фактические проценты
                    } else {
                        negativDeal2.append(0)
                    }
                }
            }
            
            for (index, value1) in negativDeal1.enumerated() {
                if index < negativDeal2.count {                                 // индекс не выходит за пределы второго массива
                    let value2 = negativDeal2[index]
                    if value2 < value1 {
                        
                        let  xxx = (value2) - (value1)
                        
                        rezaltCountIncreaseTheoryRisk.append(xxx)
                        
                    }
                }
            }
            finalRezalt = rezaltCountIncreaseTheoryRisk.reduce(0, +)
            
        }
        return abs(finalRezalt)
    }
    
    //MARK: СРЕДНЯЯ ДОПУЩЕННАЯ ПРОСАДКА %
    public  func  middleDrawDownRisk () -> Decimal {
        var array: [Decimal] = []
        var rezalt: Decimal = 0
        var summ: Decimal = 0
        var count: Decimal = 0
        
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].drawDownRisk                   //хранит все просадки
                let myDecimal = convertStringInDecimal(myString: x)        // перевел в Decimal из базы данных
                array.append(myDecimal)
            }
            
            summ = array.reduce(0, +)
            count = Decimal(array.count)
            
            summ == 0 || count == 0 ? (rezalt = 0) : (rezalt = summ / count)
            
        }
        return rezalt
    }
    
    
    //MARK: СРЕДНЯЯ НЕЗАФИКСИРОВАННАЯ ПРИБЫЛЬ %
    public  func  middleDrawDownProfit () -> Decimal {
        var array: [Decimal] = []
        var rezalt: Decimal = 0
        var summ: Decimal = 0
        var count: Decimal = 0
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].drawUpProfit                   //хранит все незафиксир прибыли
                let myDecimal = convertStringInDecimal(myString: x)        // перевел в Decimal из базы данных
                array.append(myDecimal)
            }
        }
        summ = array.reduce(0, +)
        count = Decimal(array.count)
        
        summ == 0 || count == 0 ? (rezalt = 0) : (rezalt = summ / count)
        
        return rezalt
    }
    
    
    
    //MARK: СРЕДНЯЯ расчетная прибыль (take-profit) %
    public  func  middleTakeProfit () -> Decimal {
        var array: [Decimal] = []
        var rezalt: Decimal = 0
        var summ: Decimal = 0
        var count: Decimal = 0
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].potentialProc                   //хранит все тейк профиты (это расчетное значение в % по графику)
                let myDecimal = convertStringInDecimal(myString: x)        // перевел в Decimal из базы данных
                array.append(myDecimal)
            }
        }
        summ = array.reduce(0, +)
        count = Decimal(array.count)
        
        summ == 0 || count == 0 ? (rezalt = 0) : (rezalt = summ / count)
        return rezalt
    }
    
    //MARK: процент всего прибыльных сделок
    public func procentProfitDeal() -> Double {
        var profitDeal = 0
        var rez = 0.0
        var arrayCountPofitDeal: [Decimal] = []
        if manager.mainCell.count >= 1 {
            
            for i in 0...(manager.mainCell.count - 1) {
                let x = manager.mainCell[i].factualRezaltValue // все прибыли всех сделок
                let h = convertStringInDecimal(myString: x) // конвертируем из опционального стринга в Decimal
                
                if h > 0 {
                    arrayCountPofitDeal.append(h)
                }
            }
            profitDeal = arrayCountPofitDeal.count // только прибыльные сделки
            
            let countAllDeal = manager.mainCell.count // всего сделок
            
            if countAllDeal > 0 {
                rez = (Double(profitDeal) / Double(countAllDeal)) * 100 // расчет процента
            }
        }
        return rez.rounded()
    }
    
    
    
    //MARK: процент всего убыточных сделок
    public func  procentLossDeal () -> Double {
        var arrayCountPofitDeal: [Decimal] = []
        var profitDeal = 0
        var rez = 0.0
        if manager.mainCell.count >= 1 {
            arrayCountPofitDeal.removeAll() // Очистка массива перед подсчетом
            for i in 0...(manager.mainCell.count - 1) {
                let x = manager.mainCell[i].factualRezaltValue // все прибыли всех сделок
                let h = convertStringInDecimal(myString: x) // конвертируем из опционального стринга в Decimal
                if h < 0 {
                    arrayCountPofitDeal.append(h)
                }
            }
            profitDeal = arrayCountPofitDeal.count // только прибыльные сделки
            let countAllDeal = manager.mainCell.count // всего сделок
            if countAllDeal > 0 {
                rez = (Double(profitDeal) / Double(countAllDeal)) * 100 // расчет процента
            }
        }
        return rez.rounded()
    }
    
    
    //MARK: карточка 1   ожидание прибыли
    public func  mathExpectatfionProfit () -> Decimal {
        var arrayCountLossDeal: [Decimal] = []
        var arrayCountProfitDeal: [Decimal] = []
        // все значения всех убыточных сделок
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue
                let h = convertStringInDecimal(myString: x)
                
                if h < 0 {
                    arrayCountLossDeal.append(h)
                }
            }
            
        }
        // все значения всех прибыльных сделок
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue
                let h = convertStringInDecimal(myString: x)
                
                if h > 0 {
                    arrayCountProfitDeal.append(h)
                }
            }
            
        }
        // число всех сделок всего
        let countAllDeal = Decimal(manager.mainCell.count)
        
        // число прибыльных сделок
        let countProfitDeal = Decimal(arrayCountProfitDeal.count)
        
        //процент прибыльных сделок
        let procentProfitDeal = (countProfitDeal / countAllDeal) * 100
        
        //средняя прибыль
        let midProffit = (arrayCountProfitDeal.reduce(0, +)) / countProfitDeal
        
        // ожидание прибыли
        var expProfit = (procentProfitDeal * midProffit) / 100
        
        expProfit = roundDecimal(expProfit)
        if expProfit.isNaN {
            expProfit = 0.1
        }
        return expProfit
    }
    
    
    //MARK: карточка 1   ожидание убытка
    public func  mathExpectatfionLoss () -> Decimal {
        var arrayCountLossDeal: [Decimal] = []
        var arrayCountProfitDeal: [Decimal] = []
        // все значения всех убыточных сделок
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue
                let h = convertStringInDecimal(myString: x)
                
                if h < 0 {
                    arrayCountLossDeal.append(h)
                }
            }
            
        }
        // все значения всех прибыльных сделок
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue
                let h = convertStringInDecimal(myString: x)
                
                if h > 0 {
                    arrayCountProfitDeal.append(h)
                }
            }
            
        }
        // число всех сделок всего
        let countAllDeal = Decimal(manager.mainCell.count)
        
        //число убыточны сделок
        let countLossDeal = Decimal(arrayCountLossDeal.count)
        
        //процент убыточных сделок
        let procentLossDeal = (countLossDeal / countAllDeal) * 100
        
        //средний убыток
        let midLoss = (arrayCountLossDeal.reduce(0, +)) / countLossDeal
        
        //ожидание убытка
        var expLoss = (procentLossDeal * midLoss) / 100
        
        expLoss = roundDecimal(expLoss)
        
        if expLoss.isNaN {
            expLoss = 0.01
        }
        return expLoss
    }
    
    
    
    //MARK: карточка 1 математическое ожидание ответ это средняя ожидаемая прибыль в сделке
    public func mathExpectation() -> Decimal {
        var arrayCountLossDeal: [Decimal] = []
        var arrayCountProfitDeal: [Decimal] = []
        // все значения всех убыточных сделок
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue
                let h = convertStringInDecimal(myString: x)
                
                if h < 0 {
                    arrayCountLossDeal.append(h)
                }
            }
            
        }
        // все значения всех прибыльных сделок
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].factualRezaltValue
                let h = convertStringInDecimal(myString: x)
                
                if h > 0 {
                    arrayCountProfitDeal.append(h)
                }
            }
            
        }
        // число всех сделок всего
        let countAllDeal = Decimal(manager.mainCell.count)
        //число убыточны сделок
        let countLossDeal = Decimal(arrayCountLossDeal.count)
        // число прибыльных сделок
        let countProfitDeal = Decimal(arrayCountProfitDeal.count)
        
        //процент прибыльных сделок
        let procentProfitDeal = (countProfitDeal / countAllDeal) * 100
        //процент убыточных сделок
        let procentLossDeal = (countLossDeal / countAllDeal) * 100
        
        //средний убыток
        let midLoss = (arrayCountLossDeal.reduce(0, +)) / countLossDeal
        //средняя прибыль
        let midProffit = (arrayCountProfitDeal.reduce(0, +)) / countProfitDeal
        
        //ожидание убытка
        let expLoss = procentLossDeal * midLoss
        // ожидание прибыли
        let expProfit = procentProfitDeal * midProffit
        
        var mathExp = (expProfit - abs(expLoss)) / 100
        
        mathExp = roundDecimal(mathExp)
        
        if mathExp.isNaN {
            mathExp = 0.01
        }
       
        return mathExp
    }
    
    
   
    
    
    //MARK: СРЕДНЯЯ КОМИССИЯ ВСЕХ СДЕЛОК
    public  func  middleComissions() -> Decimal {
        var array: [Decimal] = []
        var rezalt: Decimal = 0
        var summ: Decimal = 0
        var count: Decimal = 0
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].comissionValue
                let myDecimal = convertStringInDecimal(myString: x)
                
                array.append(myDecimal)
            }
        }
        summ = array.reduce(0, +)
        count = Decimal(array.count)
        
        summ == 0 || count == 0 ? (rezalt = 0) : (rezalt = summ / count)
        rezalt = roundDecimal(rezalt)
        return rezalt
    }
    
    
    //MARK: СРЕДНee ПЛЕЧО ВСЕХ СДЕЛОК
    public  func  middleArm() -> Decimal {
        var array: [Decimal] = []
        var rezalt: Decimal = 0
        var summ: Decimal = 0
        var count: Decimal = 0
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].armValue
                let myDecimal = convertStringInDecimal(myString: x)
                
                array.append(myDecimal)
            }
        }
        summ = array.reduce(0, +)
        count = Decimal(array.count)
        
        summ == 0 || count == 0 ? (rezalt = 0) : (rezalt = summ / count)
        
        rezalt = roundDecimal(rezalt)
        return rezalt
    }
    
    //MARK: функция возвращает число раз совершения каждой ошибки
    public func countMistakes() -> [Int] {
        
        var arrayAllMisstakes: [String] = []
        
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x = manager.mainCell[i].allMistakes ?? "джони, косяк"
                
                arrayAllMisstakes.append(x)
            }
        }
        
        let coumistake1 = arrayAllMisstakes.filter { $0 == " Преждевременный вход (жадность)" }.count
        let coumistake2 = arrayAllMisstakes.filter { $0 == " Преждевременно закрыл позицию (страх)" }.count
        let coumistake3 = arrayAllMisstakes.filter { $0 == " Не установлен stop-loss" }.count
        let coumistake4 = arrayAllMisstakes.filter { $0 == " Нужно было оставить часть позиции" }.count
        let coumistake5 = arrayAllMisstakes.filter { $0 == " Нужно было зайти в сделку частями" }.count
        let coumistake6 = arrayAllMisstakes.filter { $0 == " Невнимательность" }.count
        let coumistake7 = arrayAllMisstakes.filter { $0 == " Не проанализированы все тайм фреймы" }.count
        let coumistake8 = arrayAllMisstakes.filter { $0 == " Не была закрыта позиция после достижения цели или появления оснований" }.count
        let coumistake9 = arrayAllMisstakes.filter { $0 == " Была прибыль, но получилсяя убыток, не переставлен стоп в безубыток" }.count
        let coumistake10 = arrayAllMisstakes.filter { $0 == " Выполнен переворот позиции на эмoциях" }.count
        let coumistake11 = arrayAllMisstakes.filter { $0 == " Вход в памп (ракету) на эмоциях" }.count
        let coumistake12 = arrayAllMisstakes.filter { $0 == " Неправильно расчитан риск в сделке" }.count
        let coumistake13 = arrayAllMisstakes.filter { $0 == " Не было поджатия цены к уровню" }.count
        let coumistake14 = arrayAllMisstakes.filter { $0 == " Интуитивный вход в сделку или на эмоциях, без оснований" }.count
        let coumistake15 = arrayAllMisstakes.filter { $0 == " Поздняя или преждевременная отработка ретеста" }.count
        let coumistake16 = arrayAllMisstakes.filter { $0 == " Торговля в уставшем, нестабильном эмоциональном состоянии" }.count
        let coumistake17 = arrayAllMisstakes.filter { $0 == " Не был установлен stop-profit" }.count
        let coumistake18 = arrayAllMisstakes.filter { $0 == " Некачественный анализ поводырей или торговля против поводыря" }.count
        let coumistake19 = arrayAllMisstakes.filter { $0 == " Упущен новостной фон" }.count
        let coumistake20 = arrayAllMisstakes.filter { $0 == " Некачественный анализ объемов" }.count
        let coumistake21 = arrayAllMisstakes.filter { $0 == " Не учтены зоны ликвидаций stop-loss (механика рынка)" }.count
        let coumistake22 = arrayAllMisstakes.filter { $0 == " Не плноценный анализ всех тайм фреймов" }.count
        let coumistake23 = arrayAllMisstakes.filter { $0 == " Торговля после плохой или очень прибыльной сделки" }.count
        let coumistake24 = arrayAllMisstakes.filter { $0 == " Торговля после нарушения дневного риска" }.count
        let coumistake25 = arrayAllMisstakes.filter { $0 == " Повышенное торговое плечоp" }.count
        let coumistake26 = arrayAllMisstakes.filter { $0 == "  Вход в ”первую попавшуюся сделку”" }.count
        let coumistake27 = arrayAllMisstakes.filter { $0 == " Торговля по советам других" }.count
        let coumistake28 = arrayAllMisstakes.filter { $0 == " Плохой анализ общего наратива рынка или поведения цены инструмента" }.count
        
        let count: [Int] = [coumistake1, coumistake2, coumistake3, coumistake4,
                            coumistake5, coumistake6, coumistake7, coumistake8, coumistake9,
                            coumistake10, coumistake11, coumistake12,coumistake13, coumistake14,
                            coumistake15, coumistake16, coumistake17, coumistake18, coumistake19,
                            coumistake20, coumistake21, coumistake22, coumistake23, coumistake24,
                            coumistake25, coumistake26, coumistake27, coumistake28   ]
      
        return count
    }
    
    
    
    
//    
//    //MARK: вероятность банкротства счета
    public func chanceBankrot22() -> String {
        let middProfit0 = AllDataTradeStatistics.allDataTradeStatistics.middleRezaltAllProfitDeals()
        let midLoss0 = AllDataTradeStatistics.allDataTradeStatistics.middleRezaltAllLossDeals()
        let profitRisk0 = abs(middProfit0 / midLoss0)
        
        print("соотношение = ===  \(profitRisk0) ")
        
        
        
        let mathExp = AllDataTradeStatistics.allDataTradeStatistics.mathExpectation()
        let valueDepo = AllDataTradeStatistics.allDataTradeStatistics.middleFactualDepozit()
        let procentMath = ((mathExp / valueDepo) * 100)
        let midArm =  AllDataTradeStatistics.allDataTradeStatistics.middleArm()
        let coeficient = (AllDataTradeStatistics.allDataTradeStatistics.middleFactualLossProcentRezalt()) - abs(AllDataTradeStatistics.allDataTradeStatistics.middleDrawDownRisk())        
        
        let rezCoeff = (midArm * 1 * coeficient) // это доп проценты риска
        let rezCoeffConvert: Double = (Double(truncating: NSDecimalNumber(decimal: rezCoeff))).rounded()
        
//        print("сред плечо = ===  \(midArm) ")
//        print("сам коэф coeficient = ===  \(coeficient) ")
//        
//        print("коэфф 1111 = ===  \(rezCoeff) ")       
//        print("мат ожид проц = ===  \(procentMath) ")

    //    let rez10 = valueDepo * pow( (1 +  procentMath / 100), (10) )
        let rez20 = valueDepo * pow( (1 +  procentMath / 100), (20) )
//        let rez30 = valueDepo * pow( (1 +  procentMath / 100), (30) )
//        let rez40 = valueDepo * pow( (1 +  procentMath / 100), (40) )
//        let rez50 = valueDepo * pow( (1 +  procentMath / 100), (50) )
//        let rez60 =  valueDepo * pow( (1 +  procentMath / 100), (60) )
//        let rez70 = valueDepo * pow( (1 +  procentMath / 100), (70) )
//        let rez80 = valueDepo * pow( (1 +  procentMath / 100), (80) )
//        let rez90 = valueDepo * pow( (1 +  procentMath / 100), (90) )
//        let rez100 = valueDepo * pow( (1 +  procentMath / 100), (100) )

    //    let finalRez10 = ((rez10 / valueDepo) * 100) - 100
        let finalRez20 = ((rez20 / valueDepo) * 100) - 100
//        let finalRez30 = ((rez30 / valueDepo) * 100) - 100
//        let finalRez40 = ((rez40 / valueDepo) * 100) - 100
//        let finalRez50 = ((rez50 / valueDepo) * 100) - 100
//        let finalRez60 = ((rez60 / valueDepo) * 100) - 100
//        let finalRez70 = ((rez70 / valueDepo) * 100) - 100
//        let finalRez80 = ((rez80 / valueDepo) * 100) - 100
//        let finalRez90 = ((rez90 / valueDepo) * 100) - 100
//        let finalRez100 = ((rez100 / valueDepo) * 100) - 100
//        
 //       print("вероятность 1 = ===  \(finalRez10) ")
 //       print("вероятность 2 = === \(finalRez20) ")
//        print("вероятность 3 = === \(finalRez30) ")
//        print("вероятность 4 = === \(finalRez40) ")
//        print("вероятность 5 = === \(finalRez50) ")
//        print("вероятность 6 = === \(finalRez60) ")
//        print("вероятность 7 = === \(finalRez70) ")
//        print("вероятность 8 = === \(finalRez80) ")
//        print("вероятность 9 = === \(finalRez90) ")
//        print("вероятность 10 = === \(finalRez100) ")
        
        var rezProcent: Double = 0
        
        let finalRez100convert: Double = (Double(truncating: NSDecimalNumber(decimal: finalRez20))).rounded()
        
        var rezUnderZero = abs(finalRez100convert) + abs(rezCoeffConvert)
        
        if (rezUnderZero > 100) {
            rezUnderZero = 100
        }
        finalRez20 > 0 ? (rezProcent = abs(rezCoeffConvert)) : (rezProcent = rezUnderZero)
        
        var rezSuka = 0
        
        if rezProcent.isNaN {
             rezSuka = 0
        } else {
             rezSuka = (Int(rezProcent))
        }
        
        
     //   print("вероятность ликвидации = \(String(abs(rezProcent))) %")
        return "\(String(abs(rezSuka)))%"
    }
     
    //MARK: ДЛЯ КАЛЕНДАРЯ массив кортежей всех дней и сумм итоговых за этот день
    public func dataSetup() -> [(String, String)] {
        // Создал массив кортежей всех сделок
        var arrayRezalts = [(Date?, String?)]()
        

        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                let rezalt = manager.mainCell[i].factualRezaltValue
                
       //         let date = manager.mainCell[i].data
                let date2String = manager.mainCell[i].myDate

                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "yyyy-MM-dd HH:mm"
                dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)

                if let date2String = date2String, let date2 = dateFormatter.date(from: date2String) {
                  
                    print("Преобразованная date2: \(date2)")

                    arrayRezalts.append((date2, rezalt))
                } else {
                    print("Не удалось преобразовать date2 строку в дату.")
                }
            }
        }
       
        
        // Обрежу дату до числа дней и приведу все значения к строкам
        var arrayRezaltsCut = [(String, String)]()
        for i in arrayRezalts {
            let data = String(describing: i.0)
            let dataCut = String(data.prefix(19))
            let dataCut2 = String(dataCut.dropFirst(9))

            let rezStr: String = (i.1) ?? ""
            arrayRezaltsCut.append((dataCut2, rezStr))
        }
      
        // Сравниваю даты и складываю результаты
        var dateSums: [String: Int] = [:]
        
        for (date, numberString) in arrayRezaltsCut {
            if let number = Int(numberString) {
                dateSums[date, default: 0] += number
            }
        }
        let result = dateSums.map { ($0.key, String($0.value)) } //хранит массив кортежей всех дней и сумм итоговых за этот день
      
        return result
    }
    
    
    //MARK: ДЛЯ КАЛЕНДАРЯ число ячеек = число месяцев  + сумма за месяц
    public func dataSetupMounth() -> [(String, String)] {
        let arrayAllDateValue = AllDataTradeStatistics.allDataTradeStatistics.dataSetup()
        var arrayAllDateValueCut = [(String, String)]()
        
        for i in arrayAllDateValue {
            let data = String(describing: i.0)
            let dataCut = String(data.prefix(7))
            arrayAllDateValueCut.append((dataCut, i.1))  // все дни + суммы за каждый день (но месяц обрезан)
        }
        // сортирую по уникальности мясяца + сумма за месяц
        var dateMounthSumm: [String: Int] = [:]
        for (date, numberString) in arrayAllDateValueCut {
            if let number = Int(numberString) {
                dateMounthSumm[date, default: 0] += number
            }
        }
        let result = dateMounthSumm.map { ($0.key, String($0.value)) }
        return result
    }
    
    
    //MARK: ДЛЯ КАЛЕНДАРЯ число ячеек = число месяцев  + все дни месяца с итоговой суммой за каждый день
    func reorganizeData(arrayAllDateValue: [(String, String)]) -> [(String, [String])] {
        var monthData = [String: [String]]()

      
        let daysInMonth = 31
        for (date, value) in arrayAllDateValue {
            
            let monthYear = String(date.prefix(7))
            let day = Int(date.suffix(2)) ?? 0

            if monthData[monthYear] == nil {
                monthData[monthYear] = Array(repeating: "0", count: daysInMonth)
            }

            if day > 0 && day <= daysInMonth {
               
                if Int(value) ?? 0 > 0 {
                    monthData[monthYear]?[day - 1] = "+" + value
                } else {
                    monthData[monthYear]?[day - 1] =  value
                }
            }
        }
        
        var resultArray = [(String, [String])]()
        for (monthYear, values) in monthData {
            resultArray.append((monthYear, values))
        }
       
        return resultArray
    }
    

    
    
    
    
    //MARK: ДЛЯ графика [(дата), (сумма)]
    public func valueForChart() -> [ChartDataEntry] {
        
        var arrayDealDate = [(String, String)]()
        
        if manager.mainCell.count >= 1 {
            for i in 0...(manager.mainCell.count - 1) {
                
                let x1 = manager.mainCell[i].factualRezaltValue
                let x2 = x1 ?? "@"
                
                let y1 = manager.mainCell[i].myDate
                let y2 = y1 ?? "#"
                
                arrayDealDate.append((y2, x2))
            }
        }
        

        let arrayAfteSort = arrayDealDate.sorted { $0.0 < $1.0 }
        
        print("00000 = \(arrayAfteSort)")
        
        var arrayChart = [ChartDataEntry]()
        var currentSum: Double = 0.0
        var x: Double = 0
        
        for (_, value) in arrayAfteSort {
            let numericValue = Double(value) ?? 0.0
            
            currentSum += numericValue
            
            
            arrayChart.append(ChartDataEntry(x: x, y: currentSum))
            x += 1
        }
        
        print("111111 = \(arrayChart)")
        return arrayChart
    }
    
   
 
}
    
    
    
    
    
    
















extension AllDataTradeStatistics {
    
    //MARK: конвертация из  (String ?)  в (Decimal)
    func convertStringInDecimal(myString: String?) -> Decimal {
        
        let decimalValue: Decimal
        
        if let unwrappedX = myString, let decimalFromString = Decimal(string: unwrappedX) {
            decimalValue = decimalFromString
        } else {
            decimalValue = 0
        }
        return decimalValue
    }
    
  

    
    
    //MARK:  // =-=-=-=-=-=-=-=- //MARK:  // =-=-=-=-=-=-=-=- //MARK:  // =-=-=-=-=-=-=-=- //MARK:  // =
    //MARK: функция расчитывает зависимость между тремя линиями графиков, и взаисимости от их результата, - выдает нужный размер какждого графика
    func dinamicSizeCharts(viewWidth: CGFloat, chart1: Decimal, chart12: Decimal, chart2: Decimal, chart3: Decimal) -> (CGFloat, CGFloat, CGFloat) {
        
        let maxsize: CGFloat = viewWidth
        
        var sizeChart1: CGFloat = 0
        var sizeChart2: CGFloat = 0
        var sizeChart3: CGFloat = 0
        
        let size1 = (chart1) - abs(chart12)
        let size2 = chart2
        let size3 = chart3
        let arraySize = [abs(size1), abs(size2), abs(size3)].max() ?? 1
        
    
        if arraySize > 0 {
            if arraySize == size1 {
                sizeChart1 = maxsize
                sizeChart2 = (CGFloat(truncating: NSDecimalNumber(decimal: size2)) / CGFloat(truncating: NSDecimalNumber(decimal: size1))) * maxsize
                sizeChart3 = (CGFloat(truncating: NSDecimalNumber(decimal: size3)) / CGFloat(truncating: NSDecimalNumber(decimal: size1))) * maxsize
            } else if arraySize == size2 {
                sizeChart1 = (CGFloat(truncating: NSDecimalNumber(decimal: size1)) / CGFloat(truncating: NSDecimalNumber(decimal: size2))) * maxsize
                sizeChart2 = maxsize
                sizeChart3 = (CGFloat(truncating: NSDecimalNumber(decimal: size3)) / CGFloat(truncating: NSDecimalNumber(decimal: size2))) * maxsize
            } else {
                sizeChart1 = (CGFloat(truncating: NSDecimalNumber(decimal: size1)) / CGFloat(truncating: NSDecimalNumber(decimal: size3))) * maxsize
                sizeChart2 = (CGFloat(truncating: NSDecimalNumber(decimal: size2)) / CGFloat(truncating: NSDecimalNumber(decimal: size3))) * maxsize
                sizeChart3 = maxsize
            }
        }
        
        return (sizeChart1, sizeChart2, sizeChart3)
    }

    
    // MARK: функция расчитывает зависимость между несколькими линиями графиков и выдает нужный размер каждого графика
    func dinamicSizeChartsMax(viewWidth: CGFloat, charts: [Double]) -> [Double] {
        
        let maxsize: Double = viewWidth
        var sizes: [Double] = Array(repeating: 0, count: charts.count)
        
        guard charts.count > 0 else { return sizes }
        
        let arraySize = charts.map { abs($0) }.max() ?? 1
        
        for (index, chart) in charts.enumerated() {
            if arraySize > 0 {
                let aaraySize2: Double = Double(arraySize)
                sizes[index] = (Double(chart) / aaraySize2) * maxsize
            }
        }
        return sizes
    }
    
    //MARK:  // =-=-=-=-=-=-=-=- //MARK:  // =-=-=-=-=-=-=-=- //MARK:  // =-=-=-=-=-=-=-=- //MARK:  // =
    
    
    //MARK: принимает deimal  и возвращает decimal  с одним знаком после запятой
    func roundDecimal(_ value: Decimal) -> Decimal {
      
        let decimalNumber = NSDecimalNumber(decimal: value)
        
      
        let roundingBehavior = NSDecimalNumberHandler(
            roundingMode: .plain,
            scale: 1,
            raiseOnExactness: false,
            raiseOnOverflow: false,
            raiseOnUnderflow: false,
            raiseOnDivideByZero: false
        )
        
      
        let roundedValue = decimalNumber.rounding(accordingToBehavior: roundingBehavior)
        
      
        return roundedValue.decimalValue
    }

    
 
}
