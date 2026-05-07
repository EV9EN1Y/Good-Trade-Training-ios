//
//  CalendarViewController.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 22.10.2024.
//

import UIKit

class CalendarViewController: BaseViewController, UITableViewDataSource, UITableViewDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate, UITextViewDelegate {
    
    
    
    private var allDataTradeStatistics = AllDataTradeStatistics()
    private let tableCalendar = UITableView()
    private let factoryLabel = FactoryLabel()
    
    var mounth2 = "=?"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 57/255, green: 62/266, blue: 70/255, alpha: 1)
        setupTable()
        appendHeader()
        appendFooter()
        labelTop()
        swipeRight()
    }
    
    override func viewWillAppear(_ animated: Bool) {  // обновление данных перед появлением экрана
      //  manager.fetchAllPosts()  //
        tableCalendar.reloadData()
    }
    
    override func viewDidLayoutSubviews() { // действия после загрузки всех вью
        super.viewDidLayoutSubviews()
    }
    
    
    private func setupTable() {
        tableCalendar.delegate = self
        tableCalendar.dataSource = self
        tableCalendar.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableCalendar)
        tableCalendar.backgroundColor = .clear
        
        tableCalendar.register(CustomCalendar.self, forCellReuseIdentifier: "CustomCalendar")
        
        NSLayoutConstraint.activate([
            tableCalendar.topAnchor.constraint(equalTo: view.topAnchor, constant: 75),
            tableCalendar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableCalendar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableCalendar.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -60)
        ])
    }

    
    private func labelTop(){
        let topLabel = factoryLabel.fabricLabelForCalendar(addSubview: view)
        topLabel.text = "К  А  Л  Е  Н  Д  А  Р  Ь"
        topLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 40).isActive = true
        topLabel.heightAnchor.constraint(equalToConstant: 30).isActive = true
        topLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 80).isActive = true
        topLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -80).isActive = true
    }
    
    
    
}




 extension CalendarViewController {
    
     func sortMounthName(indexDate: String) -> String {
         
         var rezalt = ""
         let dataCut = String(indexDate.dropFirst(5))
         let dataCut2 = String(indexDate.prefix(4))

         switch dataCut {
         case "01": rezalt = "ЯНВАРЬ"
         case "02": rezalt = "ФЕВРАЛЬ"
         case "03": rezalt = "МАРТ"
         case "04": rezalt = "АПРЕЛЬ"
         case "05": rezalt = "МАЙ"
         case "06": rezalt = "ИЮНЬ"
         case "07": rezalt = "ИЮЛЬ"
         case "08": rezalt = "АВГУСТ"
         case "09": rezalt = "СЕНТЯБРЬ"
         case "10": rezalt = "ОКТЯБРЬ"
         case "11": rezalt = "НОЯБРЬ"
         case "12": rezalt = "ДЕКАБРЬ"
         default: rezalt = "-"
             print("месяц не распознан - че за ффф")
         }
         return   "\(dataCut2)\n" + rezalt
     }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let allDayDealAnd4eDaySumm = allDataTradeStatistics.dataSetup()
        let allDayDealAnd4eDaySumm2 = allDataTradeStatistics.reorganizeData(arrayAllDateValue: allDayDealAnd4eDaySumm)
        return allDayDealAnd4eDaySumm2.count
   
    }
    
     func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
         let cell = tableView.dequeueReusableCell(withIdentifier: "CustomCalendar", for: indexPath) as! CustomCalendar
                                                                   
         let allDayDealAnd4eDaySumm = allDataTradeStatistics.dataSetup()
         let allDayDealAnd4eDaySumm2 = allDataTradeStatistics.reorganizeData(arrayAllDateValue: allDayDealAnd4eDaySumm)
    
         let allDayDealAndDaySumm = allDayDealAnd4eDaySumm2.sorted { (first, second) -> Bool in
             return first.0 > second.0 }

         let v = allDayDealAndDaySumm[indexPath.row].0

         cell.dayRez1.text = allDayDealAndDaySumm[indexPath.row].1[0]
         cell.dayRez2.text = allDayDealAndDaySumm[indexPath.row].1[1]
         cell.dayRez3.text = allDayDealAndDaySumm[indexPath.row].1[2]
         cell.dayRez4.text = allDayDealAndDaySumm[indexPath.row].1[3]
         cell.dayRez5.text = allDayDealAndDaySumm[indexPath.row].1[4]
         cell.dayRez6.text = allDayDealAndDaySumm[indexPath.row].1[5]
         cell.dayRez7.text = allDayDealAndDaySumm[indexPath.row].1[6]
         cell.dayRez8.text = allDayDealAndDaySumm[indexPath.row].1[7]
         cell.dayRez9.text = allDayDealAndDaySumm[indexPath.row].1[8]
         cell.dayRez10.text = allDayDealAndDaySumm[indexPath.row].1[9]
         cell.dayRez11.text = allDayDealAndDaySumm[indexPath.row].1[10]
         cell.dayRez12.text = allDayDealAndDaySumm[indexPath.row].1[11]
         cell.dayRez13.text = allDayDealAndDaySumm[indexPath.row].1[12]
         cell.dayRez14.text = allDayDealAndDaySumm[indexPath.row].1[13]
         cell.dayRez15.text = allDayDealAndDaySumm[indexPath.row].1[14]
         cell.dayRez16.text = allDayDealAndDaySumm[indexPath.row].1[15]
         cell.dayRez17.text = allDayDealAndDaySumm[indexPath.row].1[16]
         cell.dayRez18.text = allDayDealAndDaySumm[indexPath.row].1[17]
         cell.dayRez19.text = allDayDealAndDaySumm[indexPath.row].1[18]
         cell.dayRez20.text = allDayDealAndDaySumm[indexPath.row].1[19]
         cell.dayRez21.text = allDayDealAndDaySumm[indexPath.row].1[20]
         cell.dayRez22.text = allDayDealAndDaySumm[indexPath.row].1[21]
         cell.dayRez23.text = allDayDealAndDaySumm[indexPath.row].1[22]
         cell.dayRez24.text = allDayDealAndDaySumm[indexPath.row].1[23]
         cell.dayRez25.text = allDayDealAndDaySumm[indexPath.row].1[24]
         cell.dayRez26.text = allDayDealAndDaySumm[indexPath.row].1[25]
         cell.dayRez27.text = allDayDealAndDaySumm[indexPath.row].1[26]
         cell.dayRez28.text = allDayDealAndDaySumm[indexPath.row].1[27]
         cell.dayRez29.text = allDayDealAndDaySumm[indexPath.row].1[28]
         cell.dayRez30.text = allDayDealAndDaySumm[indexPath.row].1[29]
         cell.dayRez31.text = allDayDealAndDaySumm[indexPath.row].1[30]
 
       //  cell.topObject()
         
         let sortMounth = sortMounthName(indexDate: v)
         cell.topLabelMounth.text = sortMounth

         let rezSummDate = sortMounth.replacingOccurrences(of: " ", with: "").replacingOccurrences(of: "\n", with: "")

         
         
         switch rezSummDate {
         case "2024ДЕКАБРЬ"   : cell.d1.text = "ВС"; cell.d2.text = "ПН"; cell.d3.text = "ВТ";  cell.d4.text = "СР"; cell.d5.text = "ЧТ";  cell.d6.text = "ПТ"; cell.d7.text = "СБ"
         case "2025ЯНВАРЬ"    : cell.d1.text = "СР"; cell.d2.text = "ЧТ"; cell.d3.text = "ПТ";  cell.d4.text = "СБ"; cell.d5.text = "ВС";  cell.d6.text = "ПН"; cell.d7.text = "ВТ"
         case "2025ФЕВРАЛЬ"   : cell.d1.text = "СБ"; cell.d2.text = "ВС"; cell.d3.text = "ПН";  cell.d4.text = "ВТ"; cell.d5.text = "СР";  cell.d6.text = "ЧТ"; cell.d7.text = "ПТ"
         case "2025МАРТ"      : cell.d1.text = "СБ"; cell.d2.text = "ВС"; cell.d3.text = "ПН";  cell.d4.text = "ВТ"; cell.d5.text = "СР";  cell.d6.text = "ЧТ"; cell.d7.text = "ПТ"
         case "2025АПРЕЛЬ"    : cell.d1.text = "ВТ"; cell.d2.text = "СР"; cell.d3.text = "ЧТ";  cell.d4.text = "ПТ"; cell.d5.text = "СБ";  cell.d6.text = "ВС"; cell.d7.text = "ПН"
         case "2025МАЙ"       : cell.d1.text = "ЧТ"; cell.d2.text = "ПТ"; cell.d3.text = "СБ";  cell.d4.text = "ВС"; cell.d5.text = "ПН";  cell.d6.text = "ВТ"; cell.d7.text = "СР"
         case "2025ИЮНЬ"      : cell.d1.text = "ВС"; cell.d2.text = "ПН"; cell.d3.text = "ВТ";  cell.d4.text = "СР"; cell.d5.text = "ЧТ";  cell.d6.text = "ПТ"; cell.d7.text = "СБ"
         case "2025ИЮЛЬ"      : cell.d1.text = "ВТ"; cell.d2.text = "СР"; cell.d3.text = "ЧТ";  cell.d4.text = "ПТ"; cell.d5.text = "СБ";  cell.d6.text = "ВС"; cell.d7.text = "ПН"
         case "2025АВГУСТ"    : cell.d1.text = "ПТ"; cell.d2.text = "СБ"; cell.d3.text = "ВС";  cell.d4.text = "ПН"; cell.d5.text = "ВТ";  cell.d6.text = "СР"; cell.d7.text = "ЧТ"
         case "2025СЕНТЯБРЬ"  : cell.d1.text = "ПН"; cell.d2.text = "ВТ"; cell.d3.text = "СР";  cell.d4.text = "ЧТ"; cell.d5.text = "ПТ";  cell.d6.text = "СБ"; cell.d7.text = "ВС"
         case "2025ОКТЯБРЬ"   : cell.d1.text = "СР"; cell.d2.text = "ЧТ"; cell.d3.text = "ПТ";  cell.d4.text = "СБ"; cell.d5.text = "ВС";  cell.d6.text = "ПН"; cell.d7.text = "ВТ"
         case "2025НОЯБРЬ"    : cell.d1.text = "СБ"; cell.d2.text = "ВС"; cell.d3.text = "ПН";  cell.d4.text = "ВТ"; cell.d5.text = "СР";  cell.d6.text = "ЧТ"; cell.d7.text = "ПТ"
         case "2025ДЕКАБРЬ"   : cell.d1.text = "ПН"; cell.d2.text = "ВТ"; cell.d3.text = "СР";  cell.d4.text = "ЧТ"; cell.d5.text = "ПТ";  cell.d6.text = "СБ"; cell.d7.text = "ВС"
         case "2026ЯНВАРЬ"    : cell.d1.text = "ЧТ"; cell.d2.text = "ПТ"; cell.d3.text = "СБ";  cell.d4.text = "ВС"; cell.d5.text = "ПН";  cell.d6.text = "ВТ"; cell.d7.text = "СР"
         case "2026ФЕВРАЛЬ"   : cell.d1.text = "ВС"; cell.d2.text = "ПН"; cell.d3.text = "ВТ";  cell.d4.text = "СР"; cell.d5.text = "ЧТ";  cell.d6.text = "ПТ"; cell.d7.text = "СБ"
         case "2026МАРТ"      : cell.d1.text = "ВС"; cell.d2.text = "ПН"; cell.d3.text = "ВТ";  cell.d4.text = "СР"; cell.d5.text = "ЧТ";  cell.d6.text = "ПТ"; cell.d7.text = "СБ"
         default:
             cell.d1.text = "ПН"; cell.d2.text = "ВТ"; cell.d3.text = "СР";  cell.d4.text = "ЧТ"; cell.d5.text = "ПТ";  cell.d6.text = "СБ"; cell.d7.text = "ВС"
         }
          
            
         
         let d1 = (Double(cell.dayRez1.text ?? "") ?? 0)
         let d2 = (Double(cell.dayRez2.text ?? "") ?? 0)
         let d3 = (Double(cell.dayRez3.text ?? "") ?? 0)
         let d4 = (Double(cell.dayRez4.text ?? "") ?? 0)
         let d5 = (Double(cell.dayRez5.text ?? "") ?? 0)
         let d6 = (Double(cell.dayRez6.text ?? "") ?? 0)
         let d7 = (Double(cell.dayRez7.text ?? "") ?? 0)
         
         let d8 = (Double(cell.dayRez8.text ?? "") ?? 0)
         let d9 = (Double(cell.dayRez9.text ?? "") ?? 0)
         let d10 = (Double(cell.dayRez10.text ?? "") ?? 0)
         let d11 = (Double(cell.dayRez11.text ?? "") ?? 0)
         let d12 = (Double(cell.dayRez12.text ?? "") ?? 0)
         let d13 = (Double(cell.dayRez13.text ?? "") ?? 0)
         let d14 = (Double(cell.dayRez14.text ?? "") ?? 0)
         
         let d15 = (Double(cell.dayRez15.text ?? "") ?? 0)
         let d16 = (Double(cell.dayRez16.text ?? "") ?? 0)
         let d17 = (Double(cell.dayRez17.text ?? "") ?? 0)
         let d18 = (Double(cell.dayRez18.text ?? "") ?? 0)
         let d19 = (Double(cell.dayRez19.text ?? "") ?? 0)
         let d20 = (Double(cell.dayRez20.text ?? "") ?? 0)
         let d21 = (Double(cell.dayRez21.text ?? "") ?? 0)
         
         let d22 = (Double(cell.dayRez22.text ?? "") ?? 0)
         let d23 = (Double(cell.dayRez23.text ?? "") ?? 0)
         let d24 = (Double(cell.dayRez24.text ?? "") ?? 0)
         let d25 = (Double(cell.dayRez25.text ?? "") ?? 0)
         let d26 = (Double(cell.dayRez26.text ?? "") ?? 0)
         let d27 = (Double(cell.dayRez27.text ?? "") ?? 0)
         let d28 = (Double(cell.dayRez28.text ?? "") ?? 0)
         
         let d29 = (Double(cell.dayRez29.text ?? "") ?? 0)
         let d30 = (Double(cell.dayRez30.text ?? "") ?? 0)
         let d31 = (Double(cell.dayRez31.text ?? "") ?? 0)
         
         cell.rez1week = d1 + d2 + d3 + d4 + d5 + d6 + d7
         cell.rez2week = d8  + d9 + d10 + d11 + d12 + d13 + d14
         cell.rez3week = d15  + d16 + d17 + d18 + d19 + d20 + d21
         cell.rez4week = d22  + d23 + d24 + d25 + d26 + d27 + d28
         cell.rez5week = d29  + d30 + d31
         let rezalt = cell.rez1week + cell.rez2week + cell.rez3week + cell.rez4week + cell.rez5week
         cell.rezMounth = rezalt

         return cell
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
         if location.x < 80 {
             self.navigationController?.popViewController(animated:  true) // выход на предыдущ экран
         }
     }
}
