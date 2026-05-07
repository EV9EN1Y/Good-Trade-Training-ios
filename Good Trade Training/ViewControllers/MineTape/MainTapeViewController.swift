//
//  ViewController.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 22.10.2024.

import Foundation
import UIKit
import CoreData
import DGCharts
import Photos

class MainTapeViewController: BaseViewController, UITableViewDataSource, UITableViewDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate, UITextViewDelegate {
    
    let tableViewMainTape = UITableView(frame: .zero, style: .plain)
    
    private let factoryButtonAnimation = FactoryButtonAnimation()
    private let fctoryLabels = FactoryLabel()
    private let riscViewController = RiskViewController()
    private var allDataTradeStatistics = AllDataTradeStatistics()
    
    private let animated = Animated()
    
    private let buttonCreateNote = UIButton()
    
    private let manager = CoreDataManager.shared // менеджер имеет доступ ко  всем данныем
  
    private let topGreenView = UIView()
    private let topLabel = UILabel()
    private let topTextFieldSearch = UITextField()
    private let searchButton = UIButton()
    
    private let topSearchView = UIView()
    private let topSearchImage = UIImageView()
    
    private let sortLabel = UILabel()
    private var sortPointDateUp = UIButton()
    private var sortPointDateDown = UIButton()
    private var sortProfitUp = UIButton()
    private var sortProfittDown = UIButton()
    private var sortExit = UIButton()
    
    private let sortBackViewMenu = UIView()
    private let viewSortMenu = UIView()
    private let lineWhite = UIView()
    
    private let viewForChart = UIView()
    
    var lineChartView: LineChartView!
    
    var valueChek = 0 // для кнопки сортировки ячеек
    
    var lblAllDeal = UILabel()
    var profitDeal = UILabel()
    var midleProfit = UILabel()
    var midleLoss = UILabel()
    var midleRisk = UILabel()
    var underRiskCount = UILabel()
    var clearProfit = UILabel()
    var chanceBankrot = UILabel()
   
   
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 57/255, green: 62/255, blue: 70/255, alpha: 1)
        
        
        appendFooter()  // добавляет подвал тапбар
        setupNoteTableView()
        buttonAddPost()
      
        hideKeyBoard()  // прячет клавиатуру при нажатии в любом месте

        DispatchQueue.main.async {
            self.setupLabelAndChart()
        }
        
        DispatchQueue.main.async {
            self.appendHeader()
        }
        
        DispatchQueue.main.async {
            self.addTopSearchBar()
            self.settingSorterMenu()
        }
      
    }
   
    override func viewWillAppear(_ animated: Bool) {  // обновление данных перед появлением экрана
        manager.fetchAllPosts()  // 
        tableViewMainTape.reloadData()

    }
    
    override func viewDidLayoutSubviews() { // действия после загрузки всех вью
        super.viewDidLayoutSubviews()
    //    self.setupLabelAndChart()
        self.gifAnimated() // анимированная ”ДОБАВИТЬ СДЕЛКУ”
        
        
      
    }
    
    
    // нажатие на ячейку
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = RedactMainTape()
        vc.main = manager.mainCell[indexPath.row]    // нажатием мы загружаем данные по инексу в сущности ячейки и переходим на экран
        
        navigationController?.pushViewController(vc, animated: true)
    }
    
    // метод удалени ячейки
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let note = manager.mainCell[indexPath.row] // берем элемент массива с индесом ячейки
            note.deleteMainCell()     // удаляем этот элемент массива с индесом ячейки из контекста
            manager.mainCell.remove(at: indexPath.row)   // из манаджер тоже удаляю
            tableView.deleteRows(at: [indexPath], with: .automatic)  // снова
         
           
            let nextVC = MainTapeViewController()
            navigationController?.pushViewController(nextVC, animated: false)
            
        }
    }
    
    // Метод для изменения текста кнопки удаления
    func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "Удалить"
    }
    
    private func setupNoteTableView(){
        view.addSubview(tableViewMainTape)
        tableViewMainTape.backgroundColor = .clear
        tableViewMainTape.dataSource = self
        tableViewMainTape.delegate = self
        
        
        tableViewMainTape.translatesAutoresizingMaskIntoConstraints = false
        
        tableViewMainTape.register(CustomTableViewCell.self, forCellReuseIdentifier: "CustomCell")
        
        NSLayoutConstraint.activate([
            tableViewMainTape.topAnchor.constraint(equalTo: view.topAnchor, constant: 330),
            tableViewMainTape.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableViewMainTape.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableViewMainTape.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -60)
        ])
    }
    
    private func buttonAddPost(){
        view.addSubview(buttonCreateNote)
        buttonCreateNote.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 1)
        buttonCreateNote.translatesAutoresizingMaskIntoConstraints = false
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(tapNewNote))
        buttonCreateNote.addGestureRecognizer(tapGesture)
        let image = UIImage(named: "plus2")
        buttonCreateNote.imageView?.contentMode = .scaleAspectFill
        buttonCreateNote.setImage(image, for: .normal)
        buttonCreateNote.layer.cornerRadius = 25
        buttonCreateNote.backgroundColor = UIColor(red: 12/255, green: 116/255, blue: 119/255, alpha: 1) //gren collor
        buttonCreateNote.tintColor = .white
        
        NSLayoutConstraint.activate([
            buttonCreateNote.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: 14),
            buttonCreateNote.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            buttonCreateNote.heightAnchor.constraint(equalToConstant: 50),
            buttonCreateNote.widthAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    // нажал добавить сделку
    @objc func tapNewNote() {
        
        //запрос на фото из галлереи
        PHPhotoLibrary.requestAuthorization { status in
               switch status {
               case .authorized:
                   // Доступ разрешен
                   print("Доступ к галерее разрешен")
               case .denied, .restricted:
                   // Доступ запрещен
                   print("Доступ к галерее запрещен")
               case .notDetermined:
                   // Статус еще не определен
                   print("Статус доступа к галерее не определен")
               case .limited: break
               @unknown default:
                   break
               }
           }
        
        let nextVC = RedactMainTape()
        navigationController?.pushViewController(nextVC, animated: true)
    }
}


// MARK: дата сорс
extension MainTapeViewController {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        manager.mainCell.count
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "CustomCell", for: indexPath) as! CustomTableViewCell

      //  cell.labelName.text = manager.mainCell[indexPath.row].texFildDescription // то что выводится на список ячеек
        
        if manager.mainCell[indexPath.row].topTextFieldHeaderRight == "SHORT" {
            cell.labelName.backgroundColor = .systemRed.withAlphaComponent(0.2)
            cell.labelName.text = (manager.mainCell[indexPath.row].texFildDescription ?? "") + " ↓"
        }
        
        if manager.mainCell[indexPath.row].topTextFieldHeaderRight == "LONG" {
            cell.labelName.backgroundColor = .systemGreen.withAlphaComponent(0.2)
            cell.labelName.text = (manager.mainCell[indexPath.row].texFildDescription ?? "") + " ↑"
        }
        
        cell.labelRezalt.text = (manager.mainCell[indexPath.row].factualRezaltValue ?? "") + "$"
        cell.labelRezaltProcent.text = (manager.mainCell[indexPath.row].factualRezaltProcent ?? "") //+ "%"
       
        
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd HH:mm"

        if let myDateString = manager.mainCell[indexPath.row].myDate,
           let date = inputFormatter.date(from: myDateString) {
            
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd.MM.yy HH:mm"
            
         
            let formattedDateString = outputFormatter.string(from: date)
            
   
            cell.labelData.text = formattedDateString
        } else {
            
            cell.labelData.text = "дата ?"
        }
      
        
        
        let x0 = cell.labelRezalt.text?.replacingOccurrences(of: "$", with: "").trimmingCharacters(in: .whitespaces) ?? ""
        (Double(x0) ?? 0) > 0 ? (cell.labelRezalt.backgroundColor = .systemGreen.withAlphaComponent(0.7)) : ( cell.labelRezalt.backgroundColor = .systemRed.withAlphaComponent(0.7))
        
        (Double(x0) ?? 0) > 0 ? (cell.labelRezaltProcent.backgroundColor = .systemGreen.withAlphaComponent(0.7)) : ( cell.labelRezaltProcent.backgroundColor = .systemRed.withAlphaComponent(0.7))
        
        return cell
    }
}

// добавление элементов в верхней карточке - статистика с графиком
extension MainTapeViewController {
    private func setupLabelAndChart() {
        
        //фон верхней карточки
        view.addSubview(viewForChart)
        viewForChart.translatesAutoresizingMaskIntoConstraints = false
        viewForChart.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 0.2)
        viewForChart.layer.cornerRadius = 15
        viewForChart.topAnchor.constraint(equalTo: view.topAnchor, constant: 75).isActive = true
        viewForChart.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 5).isActive = true
        viewForChart.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -5).isActive = true
        viewForChart.heightAnchor.constraint(equalToConstant: 220).isActive = true  //195
        
        //лейбл "В С Е   С Д Е Л К И"
        let labelAllDeal = UILabel()
        view.addSubview(labelAllDeal)
        labelAllDeal.translatesAutoresizingMaskIntoConstraints = false
        labelAllDeal.text = "В С Е   С Д Е Л К И"
        labelAllDeal.font = .systemFont(ofSize: 16, weight: .thin)
        labelAllDeal.textColor = UIColor(red: 1, green: 1, blue: 1, alpha: 1)
        labelAllDeal.topAnchor.constraint(equalTo: viewForChart.bottomAnchor, constant: 10).isActive = true
        labelAllDeal.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        

        // лейбл Сделок всего
        lblAllDeal = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
            self.lblAllDeal.text = "\(self.allDataTradeStatistics.allCounDeal())"
        riscViewController.changeCollorIsNumberInString(myUILabel: lblAllDeal, fontSize: 18, collor: .systemYellow)
        lblAllDeal.topAnchor.constraint(equalTo: viewForChart.topAnchor, constant: 5).isActive = true
        lblAllDeal.trailingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 180).isActive = true
        lblAllDeal.textAlignment = .right
        
        let lablblAllDeal = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        lablblAllDeal.text = "Сделок всего:"
        lablblAllDeal.topAnchor.constraint(equalTo: viewForChart.topAnchor, constant: 5).isActive = true
        lablblAllDeal.leadingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 5).isActive = true
        lablblAllDeal.textAlignment = .left
        
        // лейбл прибыльных сделок Прибыльных
        profitDeal = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        profitDeal.text = "\(allDataTradeStatistics.procentProfitDeal())" + "%"
        riscViewController.changeCollorIsNumberInString(myUILabel: profitDeal, fontSize: 18, collor: .systemGreen)
        profitDeal.topAnchor.constraint(equalTo: lblAllDeal.bottomAnchor, constant: 5).isActive = true
        profitDeal.trailingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 180).isActive = true
        profitDeal.textAlignment = .right
        
        let labprofitDeal = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        labprofitDeal.text = "Прибыльных:"
        labprofitDeal.topAnchor.constraint(equalTo: lblAllDeal.bottomAnchor, constant: 5).isActive = true
        labprofitDeal.leadingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 5).isActive = true
        labprofitDeal.textAlignment = .left
        
        // лейбл седняя прибыль
         midleProfit = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        midleProfit.text = "\(allDataTradeStatistics.middleRezaltAllProfitDeals())" + "$"
        riscViewController.changeCollorIsNumberInString(myUILabel: midleProfit, fontSize: 18, collor: .systemGreen)
        midleProfit.topAnchor.constraint(equalTo: profitDeal.bottomAnchor, constant: 5).isActive = true
        midleProfit.trailingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 180).isActive = true
        midleProfit.textAlignment = .right
        
        let labmidleProfit = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        labmidleProfit.text = "Ср. прибыль:"
        labmidleProfit.topAnchor.constraint(equalTo: profitDeal.bottomAnchor, constant: 5).isActive = true
        labmidleProfit.leadingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 5).isActive = true
        labmidleProfit.textAlignment = .left
        
        // лейбл средний убыток
        midleLoss = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        _ = allDataTradeStatistics.allCountLossDeal()
        let rez = allDataTradeStatistics.middleRezaltAllLossDeals()
        let rez2: Double = NSDecimalNumber(decimal: rez).doubleValue
        midleLoss.text = "\(rez2)" + "$"
        riscViewController.changeCollorIsNumberInString(myUILabel: midleLoss, fontSize: 18, collor: .systemRed)
        midleLoss.topAnchor.constraint(equalTo: midleProfit.bottomAnchor, constant: 5).isActive = true
        midleLoss.trailingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 180).isActive = true
        midleLoss.textAlignment = .right
        
        let labmidleLoss = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        labmidleLoss.text = "Ср. убыток:"
        labmidleLoss.topAnchor.constraint(equalTo: midleProfit.bottomAnchor, constant: 5).isActive = true
        labmidleLoss.leadingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 5).isActive = true
        labmidleLoss.textAlignment = .left
        
        // лейбл средний риск
        midleRisk = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        let mirez11 = allDataTradeStatistics.middleFactualLossProcentRezalt()
        let mirez22: Double = NSDecimalNumber(decimal: mirez11).doubleValue
        let mirez33 = String(format: "%.2f", mirez22)
        midleRisk.text = "\(mirez33)" + "%"
        riscViewController.changeCollorIsNumberInString(myUILabel: midleRisk, fontSize: 18, collor: .systemCyan)
        midleRisk.topAnchor.constraint(equalTo: midleLoss.bottomAnchor, constant: 5).isActive = true
        midleRisk.trailingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 180).isActive = true
        midleRisk.textAlignment = .right
        
        let labmidleRisk = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        labmidleRisk.text = "Ср. риск:"
        labmidleRisk.topAnchor.constraint(equalTo: midleLoss.bottomAnchor, constant: 5).isActive = true
        labmidleRisk.leadingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 5).isActive = true
        labmidleRisk.textAlignment = .left
        
        // лейбл превышение риска в 20% сделок
        underRiskCount = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        underRiskCount.text = "\(allDataTradeStatistics.countDealIncreaseTheoryRisk())" + " раз(а)"
        riscViewController.changeCollorIsNumberInString(myUILabel: underRiskCount, fontSize: 18, collor: .systemRed)
        underRiskCount.topAnchor.constraint(equalTo: midleRisk.bottomAnchor, constant: 5).isActive = true
        underRiskCount.trailingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 180).isActive = true
        underRiskCount.textAlignment = .right
        
        let labunderRisk = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        labunderRisk.text = "Наруш.риск:"
        labunderRisk.topAnchor.constraint(equalTo: midleRisk.bottomAnchor, constant: 5).isActive = true
        labunderRisk.leadingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 5).isActive = true
        labunderRisk.textAlignment = .left
        
        // P&L чистая прибыль
        clearProfit = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        clearProfit.text = "\(allDataTradeStatistics.allProfit())" + "$"
        riscViewController.changeCollorIsNumberInString(myUILabel: clearProfit, fontSize: 18, collor: .systemGreen)
        clearProfit.topAnchor.constraint(equalTo: underRiskCount.bottomAnchor, constant: 5).isActive = true
        clearProfit.trailingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 180).isActive = true
        clearProfit.textAlignment = .right
        
        let labProf = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        labProf.text = "Доход:"
        labProf.topAnchor.constraint(equalTo: underRiskCount.bottomAnchor, constant: 5).isActive = true
        labProf.leadingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 5).isActive = true
        labProf.textAlignment = .left
        
        // вероятность банкротства
        chanceBankrot = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        chanceBankrot.text =  allDataTradeStatistics.chanceBankrot22()
        riscViewController.changeCollorIsNumberInString(myUILabel: chanceBankrot, fontSize: 18, collor: .systemGreen)
        chanceBankrot.topAnchor.constraint(equalTo: clearProfit.bottomAnchor, constant: 5).isActive = true
        chanceBankrot.trailingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 180).isActive = true
        chanceBankrot.textAlignment = .right
        
        let labBancr = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: viewForChart)
        labBancr.text = "Риск ликвидации:"
        labBancr.topAnchor.constraint(equalTo: clearProfit.bottomAnchor, constant: 5).isActive = true
        labBancr.leadingAnchor.constraint(equalTo: viewForChart.leadingAnchor, constant: 5).isActive = true
        labBancr.textAlignment = .left
        
        
        // график
        lineChartView = LineChartView()
        viewForChart.addSubview(lineChartView)
        lineChartView.translatesAutoresizingMaskIntoConstraints = false
        
        lineChartView.backgroundColor = .black.withAlphaComponent(0.6)
        
      
        
        let dataEntries = allDataTradeStatistics.valueForChart()
   

        
        // Настройка набора данных
        let lineChartDataSet = LineChartDataSet(entries: dataEntries, label: "Sample Data")
        lineChartDataSet.colors = [NSUIColor.green] // Зеленая линия
        lineChartDataSet.drawFilledEnabled = true // Включаем заливку
        lineChartDataSet.fillColor = NSUIColor(red: 0.5, green: 1.0, blue: 0.5, alpha: 0.5) // Светло-зеленое свечение
        lineChartDataSet.fillAlpha = 0.1 // Прозрачность заливки
        lineChartDataSet.drawCirclesEnabled = false // убрал точки
        lineChartDataSet.lineCapType = .round  // загругленные уголки линии
        lineChartDataSet.lineWidth = 1.0
        lineChartDataSet.mode = .cubicBezier
        lineChartDataSet.drawValuesEnabled = false
        
        lineChartDataSet.valueTextColor = NSUIColor.white // Установите цвет текста значений
      
        // Создаем данные для графика
        let lineChartData = LineChartData(dataSet: lineChartDataSet)
        lineChartView.data = lineChartData
        
        // Настройка осей
        lineChartView.xAxis.labelPosition = .bottom
        lineChartView.xAxis.drawGridLinesEnabled = false // Отключаем сетку по оси X
        lineChartView.leftAxis.drawGridLinesEnabled = false // Отключаем сетку по оси Y
        
        lineChartView.rightAxis.enabled = false // Отключаем правую ось
        lineChartView.legend.enabled = false // Отключаем легенду
        
        // Настройка цвета осей
        lineChartView.xAxis.labelTextColor = NSUIColor.white // Цвет меток по оси X
        lineChartView.leftAxis.labelTextColor = NSUIColor.white // Цвет меток по оси Y (левый)
        
        lineChartView.layer.cornerRadius = 10
        lineChartView.layer.masksToBounds = true
        
        lineChartView.leftAxis.labelCount = 10
        lineChartView.rightAxis.labelCount = 10
   
        
        lineChartView.topAnchor.constraint(equalTo: viewForChart.topAnchor, constant: 2).isActive = true
        lineChartView.trailingAnchor.constraint(equalTo: viewForChart.trailingAnchor, constant: -2).isActive = true
        lineChartView.bottomAnchor.constraint(equalTo: chanceBankrot.bottomAnchor, constant: 0).isActive = true
        lineChartView.leadingAnchor.constraint(equalTo: chanceBankrot.trailingAnchor, constant: 5).isActive = true
        
     
                
    }
}


extension MainTapeViewController {
    // MARK: - жест для скрытия клавиатуры при нажатии на любое место экрана
    func hideKeyBoard() {
        //      let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        //     tapGesture.cancelsTouchesInView = false
        //     view.addGestureRecognizer(tapGesture)  // это все для жеста - убрать клавиатуру
    }
    @objc func hideKeyboard() { // функция убирает клавиатуру при нажатии на экран в любом месте
        
        //    view.endEditing(true)  // уборка влавиатуры
        print("после уборки клавиатуры")
    }
}


extension MainTapeViewController {
    
    func addTopSearchBar()  {
        view.addSubview(topGreenView)
        topGreenView.addSubview(topLabel)
        view.addSubview(topSearchImage)
        
        topGreenView.translatesAutoresizingMaskIntoConstraints = false
        topGreenView.backgroundColor =  UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 1)
        topGreenView.layer.cornerRadius = 0
        
        topLabel.translatesAutoresizingMaskIntoConstraints = false
        topLabel.text = "С Т А Т И С Т И К А" // "В С Е   С Д Е Л К И"
        topLabel.font = .systemFont(ofSize: 16, weight: .thin)
        topLabel.textColor = UIColor(red: 1, green: 1, blue: 1, alpha: 1)
        
        topSearchImage.translatesAutoresizingMaskIntoConstraints = false
        topSearchImage.isUserInteractionEnabled = true
        let imageName = UIImage(systemName: "arrow.up.arrow.down")
        topSearchImage.image = imageName
        topSearchImage.tintColor = .white
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(tapSorter))
        topSearchImage.addGestureRecognizer(tapGesture)
        
        
        NSLayoutConstraint.activate([
            topGreenView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 80),
            topGreenView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            topGreenView.topAnchor.constraint(equalTo: view.topAnchor, constant: 33),
            topGreenView.heightAnchor.constraint(equalToConstant: 34),
            
            
            topLabel.bottomAnchor.constraint(equalTo: topGreenView.bottomAnchor, constant: 2),
            topLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            topSearchImage.centerYAnchor.constraint(equalTo: topGreenView.centerYAnchor, constant: 0),
            topSearchImage.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -25),
            topSearchImage.heightAnchor.constraint(equalToConstant: 25),
            topSearchImage.widthAnchor.constraint(equalToConstant: 30)
        ])
        
    }
    
    
    private func settingSorterMenu() {
        //настройка онтент вью для шейпа меню
        sortBackViewMenu.translatesAutoresizingMaskIntoConstraints = false
        sortBackViewMenu.isUserInteractionEnabled = true
        view.addSubview(sortBackViewMenu)
        sortBackViewMenu.backgroundColor = .clear
        sortBackViewMenu.layer.cornerRadius = 30
        
        sortBackViewMenu.topAnchor.constraint(equalTo: view.bottomAnchor, constant: 100 ).isActive = true
        sortBackViewMenu.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        sortBackViewMenu.heightAnchor.constraint(equalToConstant: view.frame.height ).isActive = true
        sortBackViewMenu.widthAnchor.constraint(equalToConstant: view.frame.width ).isActive = true
        
        let tapSortBackView = UITapGestureRecognizer(target: self, action: #selector(tapBackSortView))
        sortBackViewMenu.addGestureRecognizer(tapSortBackView)
        
        
        // сам фон меню
        viewSortMenu.translatesAutoresizingMaskIntoConstraints = false
        sortBackViewMenu.addSubview(viewSortMenu)
        viewSortMenu.backgroundColor = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 1)
        viewSortMenu.layer.cornerRadius = 30
        
        viewSortMenu.bottomAnchor.constraint(equalTo: sortBackViewMenu.bottomAnchor, constant: -20 ).isActive = true
        viewSortMenu.leadingAnchor.constraint(equalTo: sortBackViewMenu.leadingAnchor, constant: 10).isActive = true
        viewSortMenu.trailingAnchor.constraint(equalTo: sortBackViewMenu.trailingAnchor, constant: -10).isActive = true
        viewSortMenu.heightAnchor.constraint(equalToConstant: 330).isActive = true
        
        
        //настройка пунктов меню сортировки
        
        //лейбл
        sortLabel.translatesAutoresizingMaskIntoConstraints = false
        viewSortMenu.addSubview(sortLabel)
        sortLabel.text = "С  О  Р  Т  И  Р  О  В  К  А"
        sortLabel.textColor = .white
        sortLabel.backgroundColor = .clear
        sortLabel.font = .systemFont(ofSize: 16, weight: .thin)
        
        sortLabel.topAnchor.constraint(equalTo: viewSortMenu.topAnchor, constant: 10).isActive = true
        sortLabel.centerXAnchor.constraint(equalTo: viewSortMenu.centerXAnchor).isActive = true
        sortLabel.heightAnchor.constraint(equalToConstant: 35).isActive = true
        
        
        // линия тонкая белая
        lineWhite.translatesAutoresizingMaskIntoConstraints = false
        lineWhite.backgroundColor = .white
        viewSortMenu.addSubview(lineWhite)
        
        lineWhite.topAnchor.constraint(equalTo: sortLabel.bottomAnchor, constant: 5).isActive = true
        lineWhite.leadingAnchor.constraint(equalTo: viewSortMenu.leadingAnchor).isActive = true
        lineWhite.trailingAnchor.constraint(equalTo: viewSortMenu.trailingAnchor).isActive = true
        lineWhite.heightAnchor.constraint(equalToConstant: 1).isActive = true
        
        // кнопка дата раньше
        viewSortMenu.addSubview(sortPointDateUp)
        sortPointDateUp.setTitle("дата раньше", for: .normal)
        sortPointDateUp.setTitleColor(.white, for: .normal)
        sortPointDateUp.layer.cornerRadius = 10
        sortPointDateUp.backgroundColor = .gray.withAlphaComponent(0.1)
        sortPointDateUp.translatesAutoresizingMaskIntoConstraints = false
        sortPointDateUp.layer.masksToBounds = true
        sortPointDateUp.titleLabel?.font = .systemFont(ofSize: 20, weight: .thin)
        
        NSLayoutConstraint.activate([
            sortPointDateUp.topAnchor.constraint(equalTo: lineWhite.bottomAnchor,constant: 5),
            sortPointDateUp.leadingAnchor.constraint(equalTo: lineWhite.leadingAnchor, constant: 10),
            sortPointDateUp.trailingAnchor.constraint(equalTo: lineWhite.trailingAnchor, constant: -10),
            sortPointDateUp.heightAnchor.constraint(equalToConstant: 50)
            
        ])
        let tapUp = UITapGestureRecognizer(target: self, action: #selector(tapSortDateUp))
        sortPointDateUp.addGestureRecognizer(tapUp)
        
        
        
        // кнопка дата позже
        viewSortMenu.addSubview(sortPointDateDown)
        sortPointDateDown.setTitle("дата позже", for: .normal)
        sortPointDateDown.setTitleColor(.white, for: .normal)
        sortPointDateDown.layer.cornerRadius = 10
        sortPointDateDown.backgroundColor = .gray.withAlphaComponent(0.1)
        sortPointDateDown.translatesAutoresizingMaskIntoConstraints = false
        sortPointDateDown.layer.masksToBounds = true
        sortPointDateDown.titleLabel?.font = .systemFont(ofSize: 20, weight: .thin)
        
        NSLayoutConstraint.activate([
            sortPointDateDown.topAnchor.constraint(equalTo: sortPointDateUp.bottomAnchor,constant: 5),
            sortPointDateDown.leadingAnchor.constraint(equalTo: lineWhite.leadingAnchor, constant: 10),
            sortPointDateDown.trailingAnchor.constraint(equalTo: lineWhite.trailingAnchor, constant: -10),
            sortPointDateDown.heightAnchor.constraint(equalToConstant: 50)
            
        ])
        let tapDown = UITapGestureRecognizer(target: self, action: #selector(tapSortDateDown))
        sortPointDateDown.addGestureRecognizer(tapDown)
        
        // кнопка прибыль больше
        viewSortMenu.addSubview(sortProfitUp)
        sortProfitUp.setTitle("прибыль больше", for: .normal)
        sortProfitUp.setTitleColor(.white, for: .normal)
        sortProfitUp.layer.cornerRadius = 10
        sortProfitUp.backgroundColor = .gray.withAlphaComponent(0.1)
        sortProfitUp.translatesAutoresizingMaskIntoConstraints = false
        sortProfitUp.layer.masksToBounds = true
        sortProfitUp.titleLabel?.font = .systemFont(ofSize: 20, weight: .thin)
        
        NSLayoutConstraint.activate([
            sortProfitUp.topAnchor.constraint(equalTo: sortPointDateDown.bottomAnchor,constant: 5),
            sortProfitUp.leadingAnchor.constraint(equalTo: lineWhite.leadingAnchor, constant: 10),
            sortProfitUp.trailingAnchor.constraint(equalTo: lineWhite.trailingAnchor, constant: -10),
            sortProfitUp.heightAnchor.constraint(equalToConstant: 50)
            
        ])
        let tapProfitUp = UITapGestureRecognizer(target: self, action: #selector(tapProfitUp))
        sortProfitUp.addGestureRecognizer(tapProfitUp)
        
        
        // кнопка прибыль меньше
        viewSortMenu.addSubview(sortProfittDown)
        sortProfittDown.setTitle("прибыль меньше", for: .normal)
        sortProfittDown.setTitleColor(.white, for: .normal)
        sortProfittDown.layer.cornerRadius = 10
        sortProfittDown.backgroundColor = .gray.withAlphaComponent(0.1)
        sortProfittDown.translatesAutoresizingMaskIntoConstraints = false
        sortProfittDown.layer.masksToBounds = true
        sortProfittDown.titleLabel?.font = .systemFont(ofSize: 20, weight: .thin)
        
        NSLayoutConstraint.activate([
            sortProfittDown.topAnchor.constraint(equalTo: sortProfitUp.bottomAnchor,constant: 5),
            sortProfittDown.leadingAnchor.constraint(equalTo: lineWhite.leadingAnchor, constant: 10),
            sortProfittDown.trailingAnchor.constraint(equalTo: lineWhite.trailingAnchor, constant: -10),
            sortProfittDown.heightAnchor.constraint(equalToConstant: 50)
            
        ])
        let tapProfitDown = UITapGestureRecognizer(target: self, action: #selector(tapProitDown))
        sortProfittDown.addGestureRecognizer(tapProfitDown)
        
        
        
        // кнопка exit
        viewSortMenu.addSubview(sortExit)
        sortExit.setTitle("отмена", for: .normal)
        sortExit.setTitleColor(.white, for: .normal)
        sortExit.layer.cornerRadius = 10
        sortExit.backgroundColor = .gray.withAlphaComponent(0.1)
        sortExit.translatesAutoresizingMaskIntoConstraints = false
        sortExit.layer.masksToBounds = true
        sortExit.titleLabel?.font = .systemFont(ofSize: 20, weight: .thin)
        
        NSLayoutConstraint.activate([
            sortExit.topAnchor.constraint(equalTo: sortProfittDown.bottomAnchor,constant: 15),
            sortExit.leadingAnchor.constraint(equalTo: lineWhite.leadingAnchor, constant: 10),
            sortExit.trailingAnchor.constraint(equalTo: lineWhite.trailingAnchor, constant: -10),
            sortExit.heightAnchor.constraint(equalToConstant: 50)
            
        ])
        let tapExit = UITapGestureRecognizer(target: self, action: #selector(tapExit))
        sortExit.addGestureRecognizer(tapExit)
        
        
    }
    
    
    //нажатие на кнопку сортировки
    @objc func tapSorter(){
        
        if valueChek == 0 {
            animated.myStandardAnimated(for: topSearchImage)
            upSortMenu()
        } else {
            animated.myStandardAnimated(for: topSearchImage)
            downSortMenu()
        }
    }
    
    
    // нажал на back shape
    @objc func tapBackSortView() {
        downSortMenu()
        print("нажал на back шейп сортировки")
    }
    
    // нажал на дата раньше
    @objc func tapSortDateUp(){
        animated.myStandardAnimatedSort(for: sortPointDateUp)
        print("нажата дата раньше")
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm"
        manager.mainCell =  manager.mainCell.sorted {
            
            let date1 = dateFormatter.date(from: $0.myDate ?? "") ?? Date.distantPast
            let date2 = dateFormatter.date(from: $1.myDate ?? "") ?? Date.distantPast
            return date1 < date2
        }
        tableViewMainTape.reloadData()
        downSortMenu()
    }
    
    // нажал на дата позже
    @objc func tapSortDateDown(){
        animated.myStandardAnimatedSort(for: sortPointDateDown)
        print("нажата дата позже")
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm"
        manager.mainCell =  manager.mainCell.sorted {
            
            let date1 = dateFormatter.date(from: $0.myDate ?? "") ?? Date.distantPast
            let date2 = dateFormatter.date(from: $1.myDate ?? "") ?? Date.distantPast
            return date1 > date2
        }
        tableViewMainTape.reloadData()
        downSortMenu()
    }
    
    // нажал на прибыль больше
    @objc func tapProfitUp(){
        animated.myStandardAnimatedSort(for: sortProfitUp)
        print("нажата прибыль больше")
        
        manager.mainCell =  manager.mainCell.sorted {
            let value1 = Int($0.factualRezaltValue ?? "") ?? Int.min
            let value2 = Int($1.factualRezaltValue ?? "") ?? Int.min
            return value1 > value2 // cортирую по убыванию прибыли
        }
        tableViewMainTape.reloadData()
        downSortMenu()
    }
    
    // нажал на прибыль меньше
    @objc func tapProitDown(){
        animated.myStandardAnimatedSort(for: sortProfittDown)
        print("нажата прибыль меньше")
        manager.mainCell =  manager.mainCell.sorted {
            let value1 = Int($0.factualRezaltValue ?? "") ?? Int.min
            let value2 = Int($1.factualRezaltValue ?? "") ?? Int.min
            return value1 < value2 // cортирую по убыванию прибыли
        }
        tableViewMainTape.reloadData()
        downSortMenu()
    }
    
    // нажал на отмена
    @objc func tapExit(){
        animated.myStandardAnimatedSort(for: sortExit)
        print("нажата отмена")
        downSortMenu()
    }
    
    
    
    
    
    func upSortMenu() {
        
        print("выполнилась анимация поднятия шейпа сортировки")
        UIView.animate(withDuration: 0.5,
                       delay: 0,
                       usingSpringWithDamping: 0.7, // Чем ниже, тем более "пружинистая" анимация
                       initialSpringVelocity: 0.5,  // Начальная скорость анимации
                       options: [],
                       animations: { [self] in
            
            
            
            self.sortBackViewMenu.center = CGPoint(x: self.view.center.x ,
                                                   y: self.view.center.y  )
            
            self.view.layoutIfNeeded()
            valueChek = 1
        })
        
    }
    
    func downSortMenu() {
        
        print("выполнилась анимация опускания шейпа сортировки")
        UIView.animate(withDuration: 0.5,
                       delay: 0.2,
                       usingSpringWithDamping: 0.7, // Чем ниже, тем более "пружинистая" анимация
                       initialSpringVelocity: 0.5,  // Начальная скорость анимации
                       options: [],
                       animations: { [self] in
            
            self.sortBackViewMenu.center = CGPoint(x: self.view.center.x ,
                                                   y: self.view.center.y + 1000  )
            
            self.view.layoutIfNeeded()
            valueChek = 0
        })
    }
    
    //анимация стрелки ”дабавить сделку”
    func gifAnimated() {
        if manager.mainCell.count == 0 {
            
            let lablgif = fctoryLabels.fabricLabelForMainViewStatistics(addSubview: view)
            lablgif.text = "Добавить сделку"
            lablgif.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 5).isActive = true
            lablgif.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -130).isActive = true
            lablgif.textAlignment = .center
            lablgif.textColor = .white
            
            let imageLogo = UIImageView()
            view.addSubview(imageLogo)
            
            if let imageBurgerName = UIImage(systemName: "arrowshape.down.fill") {
                imageLogo.image = imageBurgerName
            }
            
            imageLogo.contentMode = .scaleAspectFit
            imageLogo.translatesAutoresizingMaskIntoConstraints = false
            imageLogo.topAnchor.constraint(equalTo: lablgif.bottomAnchor, constant: 30).isActive = true
            imageLogo.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
            
            animateImageLogo(imageLogo) // запуск
        }
    }
    
    func animateImageLogo(_ imageLogo: UIImageView) {
        UIView.animate(withDuration: 2,
                       delay: 0,
                       usingSpringWithDamping: 1,
                       initialSpringVelocity: 1,
                       options: [],
                       animations: {
            imageLogo.center = CGPoint(x: imageLogo.center.x,
                                       y: imageLogo.center.y + 20)
        }) { _ in
            UIView.animate(withDuration: 2,
                           delay: 0,
                           usingSpringWithDamping: 1,
                           initialSpringVelocity: 1,
                           options: [],
                           animations: {
                imageLogo.center = CGPoint(x: imageLogo.center.x,
                                           y: imageLogo.center.y - 20)
            }) { _ in
                self.animateImageLogo(imageLogo) // рекурсия gifAnimated
            }
        }
    }
    
    
}

