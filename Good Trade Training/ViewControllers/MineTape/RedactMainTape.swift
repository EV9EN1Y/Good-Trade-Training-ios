//
//  RedactMainTape.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 16.11.2024.
//

import CoreData
import UIKit
import Photos



final class RedactMainTape: BaseViewController, UINavigationControllerDelegate, UITextViewDelegate, UIImagePickerControllerDelegate, UIScrollViewDelegate, UITextFieldDelegate {
    
    let manager = CoreDataManager.shared // доступ к функциям по базе данных из кор
    
    var main: MainTapeCell? // получил доступ к данным из базы данных
  
    var persistentContainer: NSPersistentContainer?
    

    static let redactMainTape = RedactMainTape()

    private let factoryLabel = FactoryLabel()
    private let factoryTextField = ForTextField()
    private let animaded = Animated()
    private let factoryUiTextView = FactoryUITextView()
    private let factoryButonSet = FactoryButtonAnimation()
    private let forecastViewController = ForecastViewController()
    
    private var keyboardHeight: CGFloat = 10 // для скрола от клавиатуры
    private let leftOffset: CGFloat = 4
    private let rightOffset: CGFloat = -4
    private let topOffset: CGFloat = 4
    private let bottonOffset: CGFloat = -4
    
    lazy var text1 = UITextField()
    lazy var text2 = UITextView()
    lazy var buttonSave = UIButton(primaryAction: actionSave)
    
    private let scrolView = UIScrollView()
    private let contentScrollView = UIView()
    private let backgrondShapeCell = UIView()
    private let topShapeGreen = UIView()
    
    private var labelOnTopHeadLeft = UITextField()
    private var topTextFieldHeaderCenter = UITextField()
    private var topTextFieldHeaderRight = UITextField()
    private var texFildDescription = UITextField()
    private var  textLongShort = UILabel()
    private var shortLongTexFild = UITextField()
    
    private let scrolSliderView = UIScrollView()
    private let contentSliderCroll = UIView()
            var addImageButton = UIButton(type: .custom)
    
    private var riskLabel = UILabel()
    private var riskProc = UITextField()
    private var potentialLabel = UILabel()
    private var potentialProc = UITextField()
    private var riscProfitLabel = UILabel()
    private var riskOfProfitText = UITextField()
    
    private var priceEnterLabel  = UILabel()
    private var priceEnterText = UITextField()
    private var armLabel  = UILabel()
    private var armValue = UITextField()
    
    private var stopLossLabel = UILabel()
    private var stopLossValue = UITextField()
    private var stopProfitLabel = UILabel()
    private var stopProfitValue = UITextField()
    
    private var textViewEnter = UITextView()
    private var textViewOut = UITextView()
    
    private var volumeEnterLabel  = UILabel()
    private var volumeEnterValue = UITextField()
    private var comissionLabel  = UILabel()
    private var comissionValue = UITextField()
    
    private var possibleRezaltLabel  = UILabel()
    private var possibleRezaltValue  = UILabel()
    private var possibleRezaltProcent  = UILabel()
    
    private var possibleLosstLabel  = UILabel()
    private var possibleLossValue  = UILabel()
    private var possibleLossProcent  = UILabel()
    
    private var factualRezaltLabel  = UILabel()
    private var factualRezaltValue  = UITextField()
    private var factualRezaltProcent  = UITextField()
    private var factualRezaltProcent2  = UITextField()
    private var factualRezaltLabelOnChart  = UILabel()
    
    private var setStop  = UILabel()
    private var setStopButton  = UILabel()
    private var setProfit  = UILabel()
    private var setProfitButton  = UILabel()
    
    private var textMistake = UITextView()
    
    private var drawDownRiskLavelLbel  = UILabel() //мах незафиксированный убыток
    private var drawDownRiskLavelValue  = UITextField()
    
    private var drawUpProfitLbel  = UILabel() //мах незафиксированная прибыль
    private var drawUpProfitValue  = UITextField()
   
    var choiceMistakeLabel = UILabel()
    var textChoiceMistake = UILabel()
    
    let viewCardChoiseMistake = UIView()
    let viewCalculate = UIView()
    let viewCardInformation = UIView()
    
    var valueChek = 0
    var valueChek2 = 0
 //   var valueChek3 = 0
    
    var mistake1 = UIButton()
    var mistake2 = UIButton()
    var mistake3 = UIButton()
    var mistake4 = UIButton()
    var mistake5 = UIButton()
    var mistake6 = UIButton()
    var mistake7 = UIButton()
    var mistake8 = UIButton()
    var mistake9 = UIButton()
    var mistake10 = UIButton()
    var mistake11 = UIButton()
    var mistake12 = UIButton()
    var mistake13 = UIButton()
    var mistake14 = UIButton()
    var mistake15 = UIButton()
    var mistake16 = UIButton()
    var mistake17 = UIButton()
    var mistake18 = UIButton()
    var mistake19 = UIButton()
    var mistake20 = UIButton()
    var mistake21 = UIButton()
    var mistake22 = UIButton()
    var mistake23 = UIButton()
    var mistake24 = UIButton()
    var mistake25 = UIButton()
    var mistake26 = UIButton()
    var mistake27 = UIButton()
    var mistake28 = UIButton()
    
    var arrayImageSlider: [Data] = []
    
    var armCalcValue = UITextField()
    var priceStopValue = UITextField()
    var priceInterValue = UITextField()
    var riskValue = UITextField()
    var sizeDepo = UITextField()
    
    var rezaltVolumeDepozit: Double = 0
    var rezalLoss: Double = 0
    var rezaltProcentLoss: Double = 0
    var rezaltArm: Double = 0
    var rezaltProcentToLoss: Double = 0
    
    var resultSummDepozit = UILabel()
    
    private let buttonAddPhotoLeft = UIButton(type: .system)
    private let buttonBackTop = UIButton(type: .system)
    private let buttonInfo = UIButton(type: .system)
    private let infoButton = UIButton(type: .system)
    private let buttonBack2 = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 57/255, green: 62/266, blue: 70/255, alpha: 1)
        view.addSubview(scrolView)
        setupViews()
        
        setButtonSave()
        hideKeyBoard()
        swipeBackVC()
        upTextForKeyboard()
      
        CoreDataManager.shared.managedObjectContext = persistentContainer?.viewContext
        
        CoreDataManager.shared.fetchAllPosts()
        
        addImageInArray()     // добавляет в массив фото из кордата
        settingScrollSlider()
        
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [self] in //иначе не обновляется сайз скролла
            self.addImageInArray()     // добавляет в массив фото из кордата
            self.settingScrollSlider()
        }
//        DispatchQueue.main.async {
//            self.textLongShortLABEL()
//        }
    }
    
    //действие при скролле убрать клавиатуру
    internal func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let scrollOffsetY = scrollView.contentOffset.y
        if scrollOffsetY < -50 {
            UIView.animate(withDuration: 0.6 ) {
                self.view.endEditing(true)
            }
        }
    }
    
    
    //MARK: ALL METODS
    private func setupViews(){
        view.addSubview(scrolView)
        myScrollCell()
        myScrollContentView()
        appendHeader()
     //   appendFooter()
        backShapeCell()
        topGreenShape()
        
    //    labelOnGrenSHapeLeft()
 //       textFieldlOnGrenSHapeCenter()
        textFieldlOnGrenSHapeRight()
       
        texFildDescriptionTop()
        textLongShortLABEL()
        LongShort()
        
        scrollSlider()
        contentScrollSlider() // пуствя
        buttonAddIMAGE()
        
        firstLine()        // 1
        secondLine()       // 2
        newThirdLine()     // 3  new
        thirdFourLine()    // 4
        fifthLine()        // 5
        sixthLine()        // 6
        seventhLine()      // 7
        the8thLine()       // 8
        the9thLine()       // 9
        
        // здесь
        
        the10thLine()      // 10
        buttonAddPhoto() // исчезающая
        setButtonBack()
        setButtoninfo()
        information()
        
        drawDownRiskLAvel() // 12
        drawUpProfitLAvel() // 13
        choiceMistake()      // 14
        information() // info
        calculateVolume()
        
        settingAllFields() // должна быть крайней - загрузка цветов и значений текстовых полей
        viewCardInfo()
         
        
       
    }
    
   
    
    
    func saveContentCellINCoeData(){
        if self.main == nil { // если новая сущность для этой ячейки равна нил - пустая
            
            //если путо - создаем новое
            self.manager.addNewTextPost(newlabelOnTopHeadLeftData:   self.labelOnTopHeadLeft.text       ?? "a1",
                                        newtopTextFieldHeaderCenter: self.topTextFieldHeaderCenter.text ?? "a2",
                                        newtopTextFieldHeaderRight: self.textLongShort.text ?? "a3",     //
                                        newtexFildDescription: self.texFildDescription.text ?? "a4",
                                        newshortLongTexFild: self.shortLongTexFild.text ?? "a5",
                                        newriskProc: self.riskProc.text ?? "a6",
                                        newpotentialProc: self.potentialProc.text ?? "a7",
                                        newriskOfProfitText: self.riskOfProfitText.text ?? "a8",
                                        newpriceEnterText: self.priceEnterText.text ?? "a9",
                                        newarmValue: self.armValue.text ?? "a10",
                                        newstopLossValue: self.stopLossValue.text ?? "a11",
                                        newstopProfitValue: self.stopProfitValue.text ?? "a12",
                                        newtextViewEnter: self.textViewEnter.text ?? "a13",
                                        newtextViewOut: self.textViewOut.text ?? "a14",
                                        newvolumeEnterValue: self.volumeEnterValue.text ?? "a15",
                                        newcomissionValue: self.comissionValue.text ?? "a16",
                                        newpossibleRezaltValue: self.possibleRezaltValue.text ?? "a17",
                                        newpossibleRezaltProcent: self.possibleRezaltProcent.text ?? "a18",
                                        newpossibleLossValue: self.possibleLossValue.text ?? "a19",
                                        newpossibleLossProcent: self.possibleLossProcent.text ?? "a20",
                                        newfactualRezaltValue: self.factualRezaltValue.text ?? "a21",
                                        newfactualRezaltProcent: self.factualRezaltProcent.text ?? "a22",
                                        newsetStopButton: self.setStopButton.text ?? "нет",
                                        newsetProfitButton: self.setProfitButton.text ?? "нет",
                                        newtextMistake: self.textMistake.text ?? "a25",
                                        newdrawUpProfit: self.drawUpProfitValue.text ?? "a26",
                                        newdrawDownRisk: self.drawDownRiskLavelValue.text ?? "a27",
                                        newallMistakes: self.textChoiceMistake.text ?? "Выберите ошибку",
                                        newMyDate: self.topTextFieldHeaderRight.text ?? "a28"
                                 
                        
                                        
            )
           
            // если уже что -то есть - перезаписываем
        } else {
            self.main?.updateMainCell(uolabelOnTopHeadLeftData:      self.labelOnTopHeadLeft.text       ?? "b1",
                                      upnewtopTextFieldHeaderCenter: self.topTextFieldHeaderCenter.text ?? "b2",
                                      uptopTextFieldHeaderRight: self.textLongShort.text ?? "b3",         //
                                      uptexFildDescription: self.texFildDescription.text ?? "b4",
                                      upshortLongTexFild: self.shortLongTexFild.text ?? "b5",
                                      upriskProc: self.riskProc.text ?? "b6",
                                      uppotentialProc: self.potentialProc.text ?? "b7",
                                      upriskOfProfitText: self.riskOfProfitText.text ?? "b8",
                                      uppriceEnterText: self.priceEnterText.text ?? "b9",
                                      uparmValue: self.armValue.text ?? "b10",
                                      upstopLossValue: self.stopLossValue.text ?? "b11",
                                      upstopProfitValue: self.stopProfitValue.text ?? "b12",
                                      uptextViewEnter: self.textViewEnter.text ?? "b13",
                                      uptextViewOut: self.textViewOut.text ?? "b14",
                                      upvolumeEnterValue: self.volumeEnterValue.text ?? "b15",
                                      upcomissionValue: self.comissionValue.text ?? "b16",
                                      uppossibleRezaltValue: self.possibleRezaltValue.text ?? "b17",
                                      uppossibleRezaltProcent: self.possibleRezaltProcent.text ?? "b18",
                                      uppossibleLossValue: self.possibleLossValue.text ?? "b19",
                                      uppossibleLossProcent: self.possibleLossProcent.text ?? "b20",
                                      upfactualRezaltValue: self.factualRezaltValue.text ?? "b21",
                                      upfactualRezaltProcent: self.factualRezaltProcent.text ?? "b22",
                                      upsetStopButton: self.setStopButton.text ?? "нет",
                                      upsetProfitButton: self.setProfitButton.text ?? "нет",
                                      uptextMistake: self.textMistake.text ?? "b25",
                                      updrawDownRisk: self.drawDownRiskLavelValue.text ?? "b26",
                                      updrawUpProfit: self.drawUpProfitValue.text ?? "b27",
                                      upallMistakes: self.textChoiceMistake.text ?? "b28"
                                   //   upmyDate: self.topTextFieldHeaderRight.text ?? "b29"
                            
          
            )
            do {
                    try self.main?.managedObjectContext?.save()
                    print("Данные успешно сохранены в Core Data. 222222")
                } catch {
                    print("Ошибка при сохранении: \(error)")
                }

        }
    }
    
    
    
    deinit {
        // Удаление наблюдателя при деинициализации
        NotificationCenter.default.removeObserver(self)
    }
    
    
    
    
    
    //MARK: скрол под backgrondShapeCell
    private func myScrollCell(){
        scrolView.backgroundColor = .clear
        scrolView.addSubview(contentScrollView)
      //  scrolView.frame = view.frame
        scrolView.alwaysBounceVertical = true
        scrolView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            scrolView.topAnchor.constraint(equalTo: view.topAnchor, constant: 0),
            scrolView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0),
            scrolView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -12),
            scrolView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0)
        ])
        scrolView.delegate = self
    }
    
    //MARK: контент вью - скролл
    private func myScrollContentView(){
        contentScrollView.translatesAutoresizingMaskIntoConstraints = false
        contentScrollView.backgroundColor = .clear
        NSLayoutConstraint.activate([
            contentScrollView.topAnchor.constraint(equalTo: scrolView.topAnchor),
            contentScrollView.bottomAnchor.constraint(equalTo: scrolView.bottomAnchor, constant: -30),
            contentScrollView.leadingAnchor.constraint(equalTo: scrolView.leadingAnchor),
            contentScrollView.trailingAnchor.constraint(equalTo: scrolView.trailingAnchor),
            contentScrollView.widthAnchor.constraint(equalTo: scrolView.widthAnchor)
            
        ])
    }
    
    //MARK: MAIN SHAPE = BACKGROUND CELL
    private func backShapeCell() {
        contentScrollView.addSubview(backgrondShapeCell)
        backgrondShapeCell.backgroundColor = UIColor(red: 182/255, green: 187/255, blue: 196/255, alpha: 1)
        backgrondShapeCell.layer.cornerRadius = 20
        backgrondShapeCell.translatesAutoresizingMaskIntoConstraints = false
        backgrondShapeCell.isUserInteractionEnabled = true
        
        NSLayoutConstraint.activate([
            backgrondShapeCell.topAnchor.constraint(equalTo: contentScrollView.topAnchor, constant: 30),
            backgrondShapeCell.centerXAnchor.constraint(equalTo: contentScrollView.centerXAnchor),
            backgrondShapeCell.leadingAnchor.constraint(equalTo: contentScrollView.leadingAnchor, constant: 2),
            backgrondShapeCell.trailingAnchor.constraint(equalTo: contentScrollView.trailingAnchor, constant: -2),
            backgrondShapeCell.bottomAnchor.constraint(equalTo: contentScrollView.bottomAnchor, constant: -20)
            
        ])
    }
    
    //MARK: green shape top header view on cell
    private func topGreenShape() {
        backgrondShapeCell.addSubview(topShapeGreen)
        topShapeGreen.backgroundColor = UIColor(red: 13/255, green: 115/255, blue: 119/255, alpha: 1)
        topShapeGreen.layer.cornerRadius = 10
        topShapeGreen.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            topShapeGreen.topAnchor.constraint(equalTo: backgrondShapeCell.topAnchor),
            topShapeGreen.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: 0),
            topShapeGreen.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: 0),
            topShapeGreen.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    
    //MARK: СТРОКА 0 - кнопка назад
    private func setButtonBack(){
        backgrondShapeCell.addSubview(buttonBackTop)
        
        let image = UIImage(systemName: "chevron.left")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 20, weight: .regular))
        buttonBackTop.setImage(image, for: .normal)
        buttonBackTop.setTitle("назад", for: .normal)
        buttonBackTop.layer.cornerRadius = 15
        buttonBackTop.tintColor = .white.withAlphaComponent(1)
        buttonBackTop.titleLabel?.font = .systemFont(ofSize: 20)
        buttonBackTop.backgroundColor = .clear
        animaded.myStandardAnimated(for: buttonBackTop)

        buttonBackTop.translatesAutoresizingMaskIntoConstraints = false
        
        buttonBackTop.leadingAnchor.constraint(equalTo: topShapeGreen.leadingAnchor, constant: 5).isActive = true
        buttonBackTop.centerYAnchor.constraint(equalTo:   topShapeGreen.centerYAnchor).isActive = true        
        buttonBackTop.heightAnchor.constraint(equalToConstant: 30).isActive = true
        buttonBackTop.widthAnchor.constraint(equalToConstant: 100).isActive = true
        
        buttonBackTop.addTarget(self, action: #selector(backVCTop), for: .touchUpInside)
    }
    
    private func setButtoninfo(){
        backgrondShapeCell.addSubview(buttonInfo)
        
        let image = UIImage(systemName: "info")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 20, weight: .regular))
        buttonInfo.setImage(image, for: .normal)
        buttonInfo.setTitle("инфо", for: .normal)
        buttonInfo.layer.cornerRadius = 15
        buttonInfo.tintColor = .white.withAlphaComponent(1)
        buttonInfo.titleLabel?.font = .systemFont(ofSize: 18)
        buttonInfo.backgroundColor = .clear
       

        buttonInfo.translatesAutoresizingMaskIntoConstraints = false
        
        buttonInfo.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: -5).isActive = true
        buttonInfo.centerYAnchor.constraint(equalTo:   topShapeGreen.centerYAnchor).isActive = true
        buttonInfo.heightAnchor.constraint(equalToConstant: 30).isActive = true
        buttonInfo.widthAnchor.constraint(equalToConstant: 100).isActive = true
        
        buttonInfo.addTarget(self, action: #selector(tapInfoTopRight), for: .touchUpInside)
    }
    

    @objc func backVCTop(){
        self.saveContentCellINCoeData() // сохранил все данные всего поста и текстовые поля и фото
        animaded.myStandardAnimated(for: buttonBackTop)

        let nextVC = MainTapeViewController()
        self.navigationController?.pushViewController(nextVC, animated: true)
    }
    
    @objc func tapInfoTopRight(){
        print("нажал инфо топ райт")
        animaded.myStandardAnimated(for: buttonInfo)
        upInfo()
    }
    
    

    //MARK: top textField RIGHT on green shape
    private func textFieldlOnGrenSHapeRight() {
        topTextFieldHeaderRight = factoryTextField.fabricTextField(addSubview: topShapeGreen)
        topTextFieldHeaderRight.alpha = 1
        topTextFieldHeaderRight.backgroundColor = .clear
        topTextFieldHeaderRight.isUserInteractionEnabled = false
        topTextFieldHeaderRight.font = .systemFont(ofSize: 18, weight: .medium)
            
        let date = Date()
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat =  "yyyy-MM-dd HH:mm"
        let formattedDate = dateFormatter.string(from: date)
        main?.myDate == nil ? (topTextFieldHeaderRight.text = formattedDate) : (topTextFieldHeaderRight.text = main?.myDate )
        topTextFieldHeaderRight.textColor = .white
        
        

        
        NSLayoutConstraint.activate([
            topTextFieldHeaderRight.centerXAnchor.constraint(equalTo: backgrondShapeCell.centerXAnchor),
            topTextFieldHeaderRight.centerYAnchor.constraint(equalTo: topShapeGreen.centerYAnchor),
            topTextFieldHeaderRight.widthAnchor.constraint(equalToConstant: 180)
        ])
    }
    
    //MARK: описание под зеленым шейпом
    private func texFildDescriptionTop() {
        texFildDescription = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        texFildDescription.text = main?.texFildDescription ?? "ТИКЕР:"
     //   texFildDescription.text = "ТИКЕР:"
        texFildDescription.font = .systemFont(ofSize: 16, weight: .medium)
        NSLayoutConstraint.activate([
            texFildDescription.centerXAnchor.constraint(equalTo: backgrondShapeCell.centerXAnchor),
            texFildDescription.topAnchor.constraint(equalTo: topShapeGreen.bottomAnchor, constant: topOffset),
            texFildDescription.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            texFildDescription.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset)
        ])
        
    
       
    }
    
    ///================== новое поле шорт лонг=====================================================с25
    func textLongShortLABEL() {
        textLongShort =  factoryLabel.fabricLabel(addSubview: backgrondShapeCell)

        textLongShort.text = main?.topTextFieldHeaderRight ?? ""                                 // -- не забыть тут поменять на данные из кор даты
        textLongShort.text == "SHORT" ? (textLongShort.backgroundColor = .systemRed.withAlphaComponent(0.6)) : (textLongShort.backgroundColor = .systemGreen.withAlphaComponent(0.6))
      
        textLongShort.textAlignment = .center
        textLongShort.font = .systemFont(ofSize: 16, weight: .medium)
        textLongShort.isUserInteractionEnabled = true
        
        
     
        NSLayoutConstraint.activate([
            textLongShort.centerXAnchor.constraint(equalTo: backgrondShapeCell.centerXAnchor),
            textLongShort.topAnchor.constraint(equalTo: texFildDescription.bottomAnchor, constant: topOffset),
            textLongShort.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            textLongShort.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset)
        ])
        textLongShort.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapTOPShortLong)) )
    }
    
    @objc func tapTOPShortLong() {
        
        switch textLongShort.text {
            
            case "":
            textLongShort.text = "LONG"
            textLongShort.backgroundColor = .systemGreen.withAlphaComponent(0.6)
            
            print("КАКАЯ_ТО ХЕРНЯ")
            
            case "SHORT":
            textLongShort.text = "LONG"
            textLongShort.backgroundColor = .systemGreen.withAlphaComponent(0.6)
            
        case "LONG":
            textLongShort.text = "SHORT"
            textLongShort.backgroundColor = .systemRed.withAlphaComponent(0.6)
            
        default:
            textLongShort.backgroundColor = .systemYellow.withAlphaComponent(0.6)
            break
        }
        
    
    }
    
    
    
    
    
    
    //MARK: шорт / лонг под зеленым шейпом
    private func LongShort() {
        shortLongTexFild = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        shortLongTexFild.text = main?.shortLongTexFild ?? "Описание сделки:"
      //  shortLongTexFild.text = "Описание сделки:"
        shortLongTexFild.font = .systemFont(ofSize: 16, weight: .medium)
        NSLayoutConstraint.activate([
            shortLongTexFild.centerXAnchor.constraint(equalTo: texFildDescription.centerXAnchor),
            shortLongTexFild.topAnchor.constraint(equalTo: texFildDescription.bottomAnchor, constant: 33),
            shortLongTexFild.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            shortLongTexFild.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset)
        ])
    }
    
    //MARK: СкроллВью для фото
    private func scrollSlider() {
        backgrondShapeCell.addSubview(scrolSliderView)
        scrolSliderView.translatesAutoresizingMaskIntoConstraints = false
        scrolSliderView.backgroundColor = .clear
        scrolSliderView.isPagingEnabled = true // Важно: isPagingEnabled ДОЛЖЕН быть false для горизонтальной прокрутки
        scrolSliderView.showsVerticalScrollIndicator = false
        scrolSliderView.showsHorizontalScrollIndicator = true
        scrolSliderView.alwaysBounceHorizontal = true
        
        NSLayoutConstraint.activate([
            scrolSliderView.topAnchor.constraint(equalTo: shortLongTexFild.bottomAnchor, constant: topOffset),
            scrolSliderView.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: 2),
            scrolSliderView.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: -1),
            scrolSliderView.heightAnchor.constraint(equalToConstant: 330)
        ])
        
      
      
    }
    
    //MARK:
    private func contentScrollSlider() {
     
    }
    
    
    
    //MARK: КНОПКА ДОБАВИТЬ ФОТО исчезающая
    private func buttonAddPhoto() {
        backgrondShapeCell.addSubview(buttonAddPhotoLeft)

        
        var config = UIButton.Configuration.filled()
        config.title = ""
        config.image = UIImage(named:  "clearPhoto")

        config.imagePlacement = .all // Разместить изображение по центру кнопки
        config.imagePadding = 1 // Внутренний отступ вокруг изображения

        config.baseBackgroundColor = .clear
        config.baseForegroundColor = .white
        
        // Применяем конфигурацию к кнопке
        buttonAddPhotoLeft.configuration = config

        // Настраиваем внешний вид кнопки
        buttonAddPhotoLeft.frame = CGRect(x: 0, y: 0, width: 50, height: 50)
        buttonAddPhotoLeft.layer.cornerRadius = 25
        buttonAddPhotoLeft.alpha = 1
        // Устанавливаем ограничения
        buttonAddPhotoLeft.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            buttonAddPhotoLeft.centerYAnchor.constraint(equalTo: scrolSliderView.centerYAnchor),
            buttonAddPhotoLeft.centerXAnchor.constraint(equalTo: backgrondShapeCell.centerXAnchor),
            buttonAddPhotoLeft.heightAnchor.constraint(equalToConstant: 325),
            buttonAddPhotoLeft.widthAnchor.constraint(equalToConstant: 210)
        ])

        buttonAddPhotoLeft.addTarget(self, action: #selector(addPhotoInSliderScroll), for: .touchUpInside)
    }
    
    
    
    //MARK: КНОПКА ДОБАВИТЬ ФОТО центральная + tap
    private func buttonAddIMAGE() {
 
            backgrondShapeCell.addSubview(addImageButton)
            
            
        let image = UIImage(systemName: "plus.circle")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 50, weight: .regular))
            addImageButton.imageView?.contentMode = .scaleAspectFill
            addImageButton.setImage(image, for: .normal)
        addImageButton.backgroundColor = .gray//UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 1)
            addImageButton.tintColor = .white
            addImageButton.layer.cornerRadius = 25
            addImageButton.alpha = 0.5
            addImageButton.frame = CGRect(x: 0, y: 0, width: 50, height: 50)
            addImageButton.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                
                addImageButton.topAnchor.constraint(equalTo: scrolSliderView.bottomAnchor, constant: -40),
                addImageButton.centerXAnchor.constraint(equalTo: backgrondShapeCell.centerXAnchor),
                addImageButton.heightAnchor.constraint(equalToConstant: 50),
                addImageButton.widthAnchor.constraint(equalToConstant: 50)
            ])
            addImageButton.addTarget(self, action: #selector(addPhotoInSliderScroll), for: .touchUpInside)
        }
    
    //MARK: Обработка нажатия на кнопу добавить фото
  
    @objc func addPhotoInSliderScroll() {
        self.animaded.myStandardAnimated(for: self.addImageButton)
        self.animaded.myStandardAnimated(for: self.buttonAddPhotoLeft)

        PHPhotoLibrary.requestAuthorization { status in
            DispatchQueue.main.async {
                switch status {
                case .authorized:
                    // Доступ разрешен
                    self.presentImagePicker()
                    
                case .denied:
                    // Доступ отклонен
                    self.showAccessDeniedAlert()
                    
                case .restricted:
                    // Доступ ограничен
                    print("Доступ к галерее ограничен.")
                    
                case .notDetermined:
                    // Статус доступа еще не определен
                    print("Статус доступа к галерее не определен.")
                    self.showAccessDeniedAlert()
                    
                case .limited:
                    // Статус лимитированного доступа
                    print("Лимитированный доступ к галерее.")
                    
                @unknown default:
                    break
                }
            }
        }
    }
//доступ к фото есть - открываю пиккер
    private func presentImagePicker() {
        let imagePicker = UIImagePickerController()
        imagePicker.sourceType = .photoLibrary
        imagePicker.delegate = self
        self.present(imagePicker, animated: true, completion: nil)
    }
// доступа нет - предлагаю его снова
    private func showAccessDeniedAlert() {
        let alert = UIAlertController(title: "Доступ к фото запрещен",
                                      message: "Пожалуйста, разрешите доступ к фото в настройках приложения.",
                                      preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Настройки", style: .default, handler: { _ in
            if let url = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
        }))
        
        alert.addAction(UIAlertAction(title: "Отмена", style: .cancel, handler: nil))
        
        //
        //алерт
        self.present(alert, animated: true, completion: nil)
    }
    
   
    // MARK: - Обработка выбора изображения пикера
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        picker.dismiss(animated: true, completion: {
   
            if let image = info[.originalImage] as? UIImage {
                
                DispatchQueue.main.async {
                    
                print("Пикер успешно выбрал изображение")
             
                    if let imageData = image.jpegData(compressionQuality: 1.0) {
                        // Конвертация изображения в Data
                        let newPhoto = imageData // Одно изображение
                       
                        if self.main == nil {
                            // Если main равен nil, создаем новый объект
                            self.manager.addNewTextPost(newlabelOnTopHeadLeftData:   self.labelOnTopHeadLeft.text       ?? "a1",
                                                        newtopTextFieldHeaderCenter: self.topTextFieldHeaderCenter.text ?? "a2",
                                                      newtopTextFieldHeaderRight: self.textLongShort.text ?? "a3",        //
                                                        newtexFildDescription: self.texFildDescription.text ?? "a4",
                                                        newshortLongTexFild: self.shortLongTexFild.text ?? "a5",
                                                        newriskProc: self.riskProc.text ?? "a6",
                                                        newpotentialProc: self.potentialProc.text ?? "a7",
                                                        newriskOfProfitText: self.riskOfProfitText.text ?? "a8",
                                                        newpriceEnterText: self.priceEnterText.text ?? "a9",
                                                        newarmValue: self.armValue.text ?? "a10",
                                                        newstopLossValue: self.stopLossValue.text ?? "a11",
                                                        newstopProfitValue: self.stopProfitValue.text ?? "a12",
                                                        newtextViewEnter: self.textViewEnter.text ?? "a13",
                                                        newtextViewOut: self.textViewOut.text ?? "a14",
                                                        newvolumeEnterValue: self.volumeEnterValue.text ?? "a15",
                                                        newcomissionValue: self.comissionValue.text ?? "a16",
                                                        newpossibleRezaltValue: self.possibleRezaltValue.text ?? "a17",
                                                        newpossibleRezaltProcent: self.possibleRezaltProcent.text ?? "a18",
                                                        newpossibleLossValue: self.possibleLossValue.text ?? "a19",
                                                        newpossibleLossProcent: self.possibleLossProcent.text ?? "a20",
                                                        newfactualRezaltValue: self.factualRezaltValue.text ?? "a21",
                                                        newfactualRezaltProcent: self.factualRezaltProcent.text ?? "a22",
                                                        newsetStopButton: self.setStopButton.text ?? "нет",
                                                        newsetProfitButton: self.setProfitButton.text ?? "нет",
                                                        newtextMistake: self.textMistake.text ?? "a25",
                                                        newdrawUpProfit: self.drawUpProfitValue.text ?? "a26",
                                                        newdrawDownRisk: self.drawDownRiskLavelValue.text ?? "a27",
                                                        newallMistakes: self.textChoiceMistake.text ?? "Выберите ошибку",
                                                        newMyDate: self.topTextFieldHeaderRight.text ?? "aа28")
                            
                            // Снова получаем ссылку на основной объект
                            self.main = self.manager.mainCell.last
                        }
                        
                        // Теперь, если main существует, добавляем фотографию
                        if let main = self.main {
                            var currentPhotos = main.photo ?? [] // Получил текущий массив фотографий
                            currentPhotos.append(newPhoto) // Добавил новое изображение
                            main.photo = currentPhotos // Обновил атрибут.photo
                            // Сохранение контекста
                            do {
                                try main.managedObjectContext?.save()
                                print("Фотография успешно добавлена в Core Data.")
                            } catch {
                                print("Ошибка при сохранении: \(error)")
                            }
                        } else {
                            print("Ошибка: объект main равен nil после сохранения текста.")
                        }
                        // Обновил массив для слайдера
                        self.addImageInArray()
                        self.settingScrollSlider()
                    } else {
                        print("Не удалось конвертировать изображение в Data.")
                    }
                    
                    
               }
            }
        })
    }
    
  
    
    func addImageInArray(){
 // пытаюсь выгрузить в массив arrayImageSlider все фотографии из атрбута photo (у photo тип var photo: [Data]? { get set } )
        // у arrayImageSlider тип var arrayImageSlider: [Data]
       arrayImageSlider = main?.photo ?? []
        
        if arrayImageSlider.count >= 1 {
            buttonAddPhotoLeft.isHidden = true
            addImageButton.isHidden = false
        } else {
            buttonAddPhotoLeft.isHidden = false
            addImageButton.isHidden = true
        }
    }
    
   
    // MARK: БЕРУ ФОТО ИЗ МАССИВА И ДОБАВЛЯЮ ИХ В СКРОЛ-СЛАЙДЕР + НАСТРОЙКИ + КНОПКИ
    func settingScrollSlider() {
     //   arrayImageSlider = main?.photo ?? [] // получаю все фото из кордата типа DATA
     
    scrolSliderView.subviews.forEach { $0.removeFromSuperview() }  // Удаляем все подвиды из scrollSliderView
    scrolSliderView.layer.sublayers?.removeAll()
        var xOffset: CGFloat = 0
        for (index, imageData) in arrayImageSlider.enumerated() { //  это массив хранит Data
            
            // Извлекаю imageData из photoCell
            guard  let image = UIImage(data: imageData) else {
                print("Не удалось извлечь изображение из photoCell с индексом \(index)")
                continue // Пропускю текущую итерацию, если не удается получить изображение
            }
            
            let imageView = UIImageView(image: image)
            imageView.translatesAutoresizingMaskIntoConstraints = false
            imageView.contentMode = .scaleAspectFill
            imageView.clipsToBounds = true
            imageView.layer.cornerRadius = 10
            imageView.tag = index // Присваиваю тег для идентификации
            
            // Жест нажатия на фото
            imageView.isUserInteractionEnabled = true
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(imageTapped(_:)))
            imageView.addGestureRecognizer(tapGesture)
            
            // Кнопка удаления
            let delButton = UIButton(type: .system)
            if let deleteImage = UIImage(systemName: "multiply")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 47, weight: .regular)) {
                delButton.setImage(deleteImage, for: .normal)
                delButton.tintColor = .white
                delButton.backgroundColor = .clear
                delButton.alpha = 0.5
                delButton.layer.cornerRadius = 20
            }
            delButton.translatesAutoresizingMaskIntoConstraints = false
            delButton.addTarget(self, action: #selector(deleteImage(_:)), for: .touchUpInside)
            delButton.tag = index
            
            scrolSliderView.addSubview(imageView)
            scrolSliderView.addSubview(delButton)
            
            NSLayoutConstraint.activate([
              
                imageView.topAnchor.constraint(equalTo: scrolSliderView.topAnchor),
                imageView.bottomAnchor.constraint(equalTo: scrolSliderView.bottomAnchor),
                imageView.widthAnchor.constraint(equalToConstant: 195),
                imageView.heightAnchor.constraint(equalToConstant: 330),
                imageView.leadingAnchor.constraint(equalTo: scrolSliderView.leadingAnchor, constant: xOffset),
                
               
                delButton.topAnchor.constraint(equalTo: imageView.topAnchor, constant: 10),
                delButton.trailingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: -10),
                delButton.heightAnchor.constraint(equalToConstant: 30),
                delButton.widthAnchor.constraint(equalToConstant: 30)
            ])
           
            xOffset += 205 // В конце цикла увеличиваем отступ для каждого фото
        }
        
        scrolSliderView.contentSize = CGSize(width: xOffset, height: scrolSliderView.frame.height)
        
        print("проверка вызова \(scrolSliderView.contentSize)") // я проверил - обновление контекнт сайз происходит и добавляется новое значение контентсайз = но при этом не происходит скрол изображений
        
        print("ширина of scrolSliderView: \(scrolSliderView.frame.width), высота: \(scrolSliderView.frame.height)")
                
    }
    
    private func uodateScroll() {
        self.addImageInArray()
        self.settingScrollSlider()
    }
    
 
    
    @objc func deleteImage(_ sender: UIButton) {
        
        let index = sender.tag

        guard let main = self.main else {
            print("Ошибка: объект main равен nil.")
            return
        }

        var currentPhotos = main.photo ?? []
        
        guard index >= 0 && index < currentPhotos.count else {
            print("Ошибка: некорректный индекс для удаления.")
            return
        }
        
        currentPhotos.remove(at: index)
        main.photo = currentPhotos

        do {
            try main.managedObjectContext?.save()
            print("Фотография успешно удалена из Core Data.")
        } catch {
            print("Ошибка при сохранении после удаления: \(error)")
        }

        self.addImageInArray()
        self.settingScrollSlider()
    }

    
    
    
    
    
    @objc private func imageTapped(_ sender: UITapGestureRecognizer) {
        guard let imageView = sender.view as? UIImageView, let image = imageView.image else { return }
        
        //  представление для увеличенного изображения
        let fullScreenView = UIView()
        fullScreenView.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        fullScreenView.isUserInteractionEnabled = true
        
        let fullScreenImageView = UIImageView(image: image)
        fullScreenImageView.contentMode = .scaleAspectFit
        fullScreenImageView.isUserInteractionEnabled = true
        fullScreenImageView.translatesAutoresizingMaskIntoConstraints = false // Важно!
        
        //  жест увеличения
        let pinchGesture = UIPinchGestureRecognizer(target: self, action: #selector(handlePinchGesture(_:)))
        fullScreenImageView.addGestureRecognizer(pinchGesture)
        
        // для перемещения + ограничения
        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(handlePanGesture(_:)))
        fullScreenImageView.addGestureRecognizer(panGesture)
        
        
        
        //  жест для закрытия
        let tapToDismiss = UITapGestureRecognizer(target: self, action: #selector(dismissFullScreenImage(_:)))
        tapToDismiss.numberOfTapsRequired = 1 //  количество тапов
        fullScreenView.addGestureRecognizer(tapToDismiss)
        
        
        fullScreenView.addSubview(fullScreenImageView)
        NSLayoutConstraint.activate([
            fullScreenImageView.topAnchor.constraint(equalTo: fullScreenView.topAnchor),
            fullScreenImageView.bottomAnchor.constraint(equalTo: fullScreenView.bottomAnchor),
            fullScreenImageView.leadingAnchor.constraint(equalTo: fullScreenView.leadingAnchor),
            fullScreenImageView.trailingAnchor.constraint(equalTo: fullScreenView.trailingAnchor)
        ])
        
        //  доступ к окну корректно для iOS 15+
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let rootViewController = windowScene.windows.first?.rootViewController {
            fullScreenView.frame = rootViewController.view.bounds
            rootViewController.view.addSubview(fullScreenView)
        }
    }
    
    
    
    // для перемещения + ограничения
    @objc private func handlePinchGesture(_ gesture: UIPinchGestureRecognizer) {
        guard let imageView = gesture.view as? UIImageView else { return }
        imageView.transform = imageView.transform.scaledBy(x: gesture.scale, y: gesture.scale)
        gesture.scale = 1
    }
    
    //  жест для закрытия
    @objc private func dismissFullScreenImage(_ sender: UITapGestureRecognizer) {
        sender.view?.removeFromSuperview()
    }
    // для перемещения + ограничения
    @objc private func handlePanGesture(_ gesture: UIPanGestureRecognizer) {
        guard let imageView = gesture.view as? UIImageView else { return }
        
        let translation = gesture.translation(in: imageView.superview)
        let newX = imageView.center.x + translation.x
        let newY = imageView.center.y + translation.y
        
        // Ограничение перемещение, чтобы изображение не выходило за пределы экрана
        let maxX = imageView.superview!.bounds.maxX - imageView.frame.width / 100
        let maxY = imageView.superview!.bounds.maxY - imageView.frame.height / 100
        let minX = imageView.superview!.bounds.minX + imageView.frame.width / 100
        let minY = imageView.superview!.bounds.minY + imageView.frame.height / 100
        
        
        imageView.center = CGPoint(x: min(max(newX, minX), maxX), y: min(max(newY, minY), maxY))
        
        gesture.setTranslation(.zero, in: imageView.superview)
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    //MARK: СТРОКА 1
    private func firstLine() {
        
        // риск лейбл
        riskLabel = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        riskLabel.text = " риск:"
        NSLayoutConstraint.activate([
            riskLabel.topAnchor.constraint(equalTo: addImageButton.bottomAnchor, constant: 0),
            riskLabel.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            riskLabel.widthAnchor.constraint(equalToConstant: 60)
        ])
        
        // риск филд
        riskProc = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        riskProc.keyboardType = .decimalPad
        if main?.riskProc == nil {
            riskProc.text = "-1"
        } else {
        riskProc.text =  (main?.riskProc ?? "")
    }
        NSLayoutConstraint.activate([
            riskProc.topAnchor.constraint(equalTo: addImageButton.bottomAnchor, constant: 0),
            riskProc.leadingAnchor.constraint(equalTo: riskLabel.trailingAnchor, constant: leftOffset),
            riskProc.widthAnchor.constraint(equalToConstant: 55)
        ])
        
        // потенциал лейбл
        potentialLabel = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        potentialLabel.text = " потенциал:"
        potentialLabel.textAlignment = .center
        NSLayoutConstraint.activate([
            potentialLabel.topAnchor.constraint(equalTo: addImageButton.bottomAnchor, constant: 0),
            potentialLabel.leadingAnchor.constraint(equalTo: riskProc.trailingAnchor, constant: leftOffset),
            potentialLabel.widthAnchor.constraint(equalToConstant: 105)
        ])
        
        // потенциал филд
        potentialProc = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        potentialProc.text = "2"
        main?.potentialProc == nil ? (potentialProc.text = "+2") : (potentialProc.text = main?.potentialProc )
        potentialProc.keyboardType = .decimalPad
        NSLayoutConstraint.activate([
            potentialProc.topAnchor.constraint(equalTo: addImageButton.bottomAnchor, constant: 0),
            potentialProc.leadingAnchor.constraint(equalTo: potentialLabel.trailingAnchor, constant: leftOffset),
            potentialProc.widthAnchor.constraint(equalToConstant: 55)
        ])
        
        
        // риск/профит филд
        riskOfProfitText = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        riskOfProfitText.isUserInteractionEnabled = false
        
        riskOfProfitText.text = main?.riskOfProfitText
        NSLayoutConstraint.activate([
            riskOfProfitText.topAnchor.constraint(equalTo: addImageButton.bottomAnchor, constant: 0),
            riskOfProfitText.widthAnchor.constraint(equalToConstant: 55),
            riskOfProfitText.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset)
        ])
        
        // риск/профит лейбл
        riscProfitLabel = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        riscProfitLabel.text = " P/R"
        riscProfitLabel.textAlignment = .center
        NSLayoutConstraint.activate([
            riscProfitLabel.topAnchor.constraint(equalTo: addImageButton.bottomAnchor, constant: 0),
            riscProfitLabel.leadingAnchor.constraint(equalTo: potentialProc.trailingAnchor, constant: leftOffset),
            riscProfitLabel.trailingAnchor.constraint(equalTo: riskOfProfitText.leadingAnchor, constant: rightOffset)
        ])
    }
    
    //MARK: СТРОКА 2
    private func secondLine() {
        
        // цена входа лейбл
        priceEnterLabel = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        priceEnterLabel.text = " цена входа:"
        NSLayoutConstraint.activate([
            priceEnterLabel.topAnchor.constraint(equalTo: riscProfitLabel.bottomAnchor, constant: topOffset),
            priceEnterLabel.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            priceEnterLabel.widthAnchor.constraint(equalToConstant: 110)
        ])
        
        // цена входа филд
        priceEnterText = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        main?.priceEnterText == nil ? (priceEnterText.text = "100") : (priceEnterText.text = main?.priceEnterText)
        priceEnterText.keyboardType = .decimalPad
        NSLayoutConstraint.activate([
            priceEnterText.topAnchor.constraint(equalTo: riscProfitLabel.bottomAnchor, constant: topOffset),
            priceEnterText.leadingAnchor.constraint(equalTo: priceEnterLabel.trailingAnchor, constant: leftOffset),
            priceEnterText.widthAnchor.constraint(equalToConstant: 140)
        ])
        
        // цена выхода филд
        armValue = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        armValue.text = "1"
                
        main?.armValue == nil ? (armValue.text = "1") : (armValue.text = main?.armValue)
        
        armValue.keyboardType = .decimalPad
        NSLayoutConstraint.activate([
            armValue.topAnchor.constraint(equalTo: riscProfitLabel.bottomAnchor, constant: topOffset),
            armValue.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset),
            armValue.widthAnchor.constraint(equalToConstant: 55)
        ])
        
        // цена выхода лейбл
        armLabel = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        armLabel.text = " плечо:"
        armLabel.textAlignment = .center
        NSLayoutConstraint.activate([
            armLabel.topAnchor.constraint(equalTo: riscProfitLabel.bottomAnchor, constant: topOffset),
            armLabel.leadingAnchor.constraint(equalTo: priceEnterText.trailingAnchor, constant: leftOffset),
            armLabel.trailingAnchor.constraint(equalTo: armValue.leadingAnchor, constant: rightOffset)
        ])
    }
    
    //MARK: новая  3 строка
    private func newThirdLine() {
        
        stopLossLabel = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        stopLossValue = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        
        stopProfitLabel = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        stopProfitValue = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        
        stopLossLabel.text = " cтоп-лосс:"
        stopLossLabel.textAlignment = .left
        stopProfitLabel.text = " тейк-профит:"
        stopProfitLabel.textAlignment = .left
        
        stopProfitValue.isEnabled = false
        stopLossValue.isEnabled = false
        
        stopLossValue.text = main?.stopLossValue
        stopProfitValue.text = main?.stopProfitValue
        
//        // стоп цена лейбл
//        NSLayoutConstraint.activate([
//            stopLossLabel.topAnchor.constraint(equalTo: armLabel.bottomAnchor, constant: topOffset),
//            stopLossLabel.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
//            stopLossLabel.widthAnchor.constraint(equalToConstant: 95),
//            
//        // стоп цена значение
//            stopLossValue.topAnchor.constraint(equalTo: armLabel.bottomAnchor, constant: topOffset),
//            stopLossValue.leadingAnchor.constraint(equalTo: stopLossLabel.trailingAnchor, constant: leftOffset),
//            stopLossValue.widthAnchor.constraint(equalToConstant: 77),
//                
//        // тейк - цена лейбл
//            stopProfitValue.topAnchor.constraint(equalTo: armLabel.bottomAnchor, constant: topOffset),
//            stopProfitValue.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset),
//            stopProfitValue.widthAnchor.constraint(equalToConstant: 77),
//                
//        // тейк цена значение
//            stopProfitLabel.topAnchor.constraint(equalTo: armLabel.bottomAnchor, constant: topOffset),
//            stopProfitLabel.leadingAnchor.constraint(equalTo: stopLossValue.trailingAnchor, constant: leftOffset),
//            stopProfitLabel.trailingAnchor.constraint(equalTo: stopProfitValue.leadingAnchor, constant: rightOffset)
//        ])
        NSLayoutConstraint.activate([
            stopLossLabel.topAnchor.constraint(equalTo: armLabel.bottomAnchor, constant: topOffset),
            stopLossLabel.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            stopLossLabel.widthAnchor.constraint(equalToConstant: 120), // фиксированная ширина

            // стоп цена значение
            stopLossValue.topAnchor.constraint(equalTo: stopLossLabel.topAnchor), // выравнивание по верхнему краю
            stopLossValue.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: -rightOffset),
            stopLossValue.leadingAnchor.constraint(equalTo: stopLossLabel.trailingAnchor, constant: leftOffset), // связь с лейблом
            stopLossValue.heightAnchor.constraint(equalTo: stopLossLabel.heightAnchor), // высота равна высоте лейбла

            // тейк - цена лейбл
            stopProfitLabel.topAnchor.constraint(equalTo: stopLossLabel.bottomAnchor, constant: topOffset), // под стоп лейблом
            stopProfitLabel.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            stopProfitLabel.widthAnchor.constraint(equalToConstant: 120), // фиксированная ширина

            // тейк цена значение
            stopProfitValue.topAnchor.constraint(equalTo: stopProfitLabel.topAnchor), // выравнивание по верхнему краю
            stopProfitValue.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: -rightOffset),
            stopProfitValue.leadingAnchor.constraint(equalTo: stopProfitLabel.trailingAnchor, constant: leftOffset), // связь с лейблом
            stopProfitValue.heightAnchor.constraint(equalTo: stopProfitLabel.heightAnchor) // высота равна высоте лейбла
        ])


        
    }
    
    //MARK: СТРОКА 4 + строка 5
    private func thirdFourLine() {
        
        // основания входа текст вью
        textViewEnter = factoryUiTextView.textFooting1(addSubview: backgrondShapeCell)
        
        if main?.textViewEnter == nil {
            textViewEnter.text = "Основания для входа:"
        } else {
            textViewEnter.text = main?.textViewEnter
        }
        
        
        textViewEnter.delegate = self
        NSLayoutConstraint.activate([
            textViewEnter.topAnchor.constraint(equalTo: stopProfitLabel.bottomAnchor, constant: topOffset),
            textViewEnter.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            textViewEnter.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset)
        ])
        
        // основания выхода текст вью
        textViewOut = factoryUiTextView.textFooting1(addSubview: backgrondShapeCell)
        
        
        if main?.textViewOut == nil {
            textViewOut.text = "Основания для выхода:"
        } else {
            textViewOut.text = main?.textViewOut
        }
        
        textViewOut.delegate = self
        NSLayoutConstraint.activate([
            textViewOut.topAnchor.constraint(equalTo: textViewEnter.bottomAnchor, constant: topOffset),
            textViewOut.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            textViewOut.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset),
            
        ])
        
    }
    
    //MARK: СТРОКА 6
    private func fifthLine() {
        
        // обьем входа лейбл
        volumeEnterLabel = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        volumeEnterLabel.text = " сумма:"
        NSLayoutConstraint.activate([
            volumeEnterLabel.topAnchor.constraint(equalTo: textViewOut.bottomAnchor, constant: topOffset),
            volumeEnterLabel.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            volumeEnterLabel.widthAnchor.constraint(equalToConstant: 70)
        ])
        
        // обьем входа текст
        volumeEnterValue = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        main?.volumeEnterValue == nil ? (volumeEnterValue.text = "1000") : (volumeEnterValue.text = main?.volumeEnterValue)
      
        volumeEnterValue.keyboardType = .numberPad
        NSLayoutConstraint.activate([
            volumeEnterValue.topAnchor.constraint(equalTo: textViewOut.bottomAnchor, constant: topOffset),
            volumeEnterValue.leadingAnchor.constraint(equalTo: volumeEnterLabel.trailingAnchor, constant: leftOffset),
            volumeEnterValue.widthAnchor.constraint(equalToConstant: 140)
        ])
        
        // плечо текст
        comissionValue = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        comissionValue.keyboardType = .decimalPad
        main?.comissionValue == nil ? (comissionValue.text = "0.03") : (comissionValue.text = main?.comissionValue)
        comissionValue.isUserInteractionEnabled = true
        NSLayoutConstraint.activate([
            comissionValue.topAnchor.constraint(equalTo: textViewOut.bottomAnchor, constant: topOffset),
            comissionValue.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset),
            comissionValue.widthAnchor.constraint(equalToConstant: 75)
        ])
        
        // плечо лейбл
        comissionLabel = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        comissionLabel.font = .systemFont(ofSize: 16, weight: .black)
        comissionLabel.text = " комиссия:"
        comissionLabel.textAlignment = .left
        NSLayoutConstraint.activate([
            comissionLabel.topAnchor.constraint(equalTo: textViewOut.bottomAnchor, constant: topOffset),
            comissionLabel.leadingAnchor.constraint(equalTo: volumeEnterValue.trailingAnchor, constant: leftOffset),
            comissionLabel.trailingAnchor.constraint(equalTo: comissionValue.leadingAnchor, constant: rightOffset)
        ])
    }
    
//    @objc func setArmCollor() {
//       
//    }
    

    
    //MARK: СТРОКА 7
    private func sixthLine() {
        possibleRezaltLabel =   factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        possibleRezaltValue =   factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        possibleRezaltProcent = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        
        possibleRezaltLabel.text = " возможный доход:"
    
        possibleRezaltValue.text = main?.possibleRezaltValue
        possibleRezaltValue.textAlignment = .center
        possibleRezaltValue.backgroundColor = .systemGreen.withAlphaComponent(0.4)
        
        
        possibleRezaltProcent.text = main?.possibleRezaltProcent
        possibleRezaltProcent.textAlignment = .center
        possibleRezaltProcent.backgroundColor = .systemGreen.withAlphaComponent(0.4)
               
        // возможный доход лейбл
        possibleRezaltLabel.topAnchor.constraint(equalTo: comissionLabel.bottomAnchor, constant: topOffset).isActive = true
        possibleRezaltLabel.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset).isActive = true
        possibleRezaltLabel.trailingAnchor.constraint(equalTo: possibleRezaltValue.leadingAnchor, constant: rightOffset).isActive = true

        // Возможный значение лейбл
        possibleRezaltValue.topAnchor.constraint(equalTo: comissionLabel.bottomAnchor, constant: topOffset).isActive = true
        possibleRezaltValue.trailingAnchor.constraint(equalTo: possibleRezaltProcent.leadingAnchor, constant: rightOffset).isActive = true
        possibleRezaltValue.widthAnchor.constraint(equalToConstant: 100).isActive = true

        // Возможный процент лейбл
        possibleRezaltProcent.topAnchor.constraint(equalTo: comissionLabel.bottomAnchor, constant: topOffset).isActive = true
        possibleRezaltProcent.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset).isActive = true
        possibleRezaltProcent.widthAnchor.constraint(equalToConstant: 70).isActive = true
    }
    
    //MARK: СТРОКА 8
    private func seventhLine() {
        possibleLosstLabel =   factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        possibleLossValue =   factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        possibleLossProcent = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        possibleLosstLabel.text = " возможный убыток:"
        
       
        possibleLossValue.text = main?.possibleLossValue
        possibleLossValue.textAlignment = .center
        possibleLossValue.backgroundColor = .systemRed.withAlphaComponent(0.4)
       
        possibleLossProcent.text = main?.possibleLossProcent
        possibleLossProcent.textAlignment = .center
        possibleLossProcent.backgroundColor = .systemRed.withAlphaComponent(0.4)
        
        // Возможный убыток лейбл
        possibleLosstLabel.topAnchor.constraint(equalTo: possibleRezaltProcent.bottomAnchor, constant: topOffset).isActive = true
        possibleLosstLabel.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset).isActive = true
        possibleLosstLabel.trailingAnchor.constraint(equalTo: possibleLossValue.leadingAnchor, constant: rightOffset).isActive = true

        // Возможный значение лейбл
        possibleLossValue.topAnchor.constraint(equalTo: possibleRezaltProcent.bottomAnchor, constant: topOffset).isActive = true
        possibleLossValue.widthAnchor.constraint(equalToConstant: 100).isActive = true
        possibleLossValue.trailingAnchor.constraint(equalTo: possibleLossProcent.leadingAnchor, constant: rightOffset).isActive = true

        // Возможный процент лейбл
        possibleLossProcent.topAnchor.constraint(equalTo: possibleRezaltProcent.bottomAnchor, constant: topOffset).isActive = true
        possibleLossProcent.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset).isActive = true
        possibleLossProcent.widthAnchor.constraint(equalToConstant: 70).isActive = true
    }
    
    //MARK: СТРОКА 9
    private func the8thLine() {
        factualRezaltLabel =   factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        factualRezaltValue =   factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        factualRezaltProcent = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        factualRezaltProcent2 = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
        factualRezaltLabelOnChart = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        
        factualRezaltProcent.isUserInteractionEnabled = false
        factualRezaltProcent2.isUserInteractionEnabled = false
        
        factualRezaltLabelOnChart.text = " фактический результат по графику"
  
        factualRezaltLabel.text = " фактический результат:"
        
        factualRezaltValue.text = "-"
        
        main?.factualRezaltValue == nil ? (factualRezaltValue.text = "1") : (factualRezaltValue.text = main?.factualRezaltValue)

        factualRezaltValue.textAlignment = .center
        
        factualRezaltValue.keyboardType = .numbersAndPunctuation
        
        factualRezaltValue.delegate = self
        
        main?.factualRezaltProcent == nil ? (factualRezaltProcent.text = "1") : (factualRezaltProcent.text = main?.factualRezaltProcent)

        factualRezaltProcent.keyboardType = .numbersAndPunctuation
        factualRezaltProcent.textAlignment = .center
        factualRezaltProcent.delegate = self
               
        
        
        factualRezaltProcent.backgroundColor = .systemYellow.withAlphaComponent(0.3) // main?.factualRezaltProcent
        factualRezaltProcent2.backgroundColor = .systemYellow.withAlphaComponent(0.3)  // main?.factualRezaltValue
        
        
        
        
        
        NSLayoutConstraint.activate([
            
            // возможный доход лейбл
            factualRezaltLabel.topAnchor.constraint(equalTo:      possibleLossProcent.bottomAnchor, constant: topOffset),
            factualRezaltLabel.leadingAnchor.constraint(equalTo:  backgrondShapeCell.leadingAnchor, constant: leftOffset),
            factualRezaltLabel.trailingAnchor.constraint(equalTo: factualRezaltValue.leadingAnchor, constant: rightOffset),
            
          
            
            // возможный значение лейбл
            factualRezaltValue.topAnchor.constraint(equalTo:      possibleLossProcent.bottomAnchor, constant: topOffset),
            factualRezaltValue.trailingAnchor.constraint(equalTo:  factualRezaltProcent.leadingAnchor, constant: rightOffset),
            factualRezaltValue.widthAnchor.constraint(equalToConstant: 100),
                        
            // процент от депо
            factualRezaltProcent2.topAnchor.constraint(equalTo:      possibleLossProcent.bottomAnchor, constant: topOffset),
            factualRezaltProcent2.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset),
            factualRezaltProcent2.widthAnchor.constraint(equalToConstant: 70),
            
            
            // то что фактически по графику
            factualRezaltProcent.topAnchor.constraint(equalTo:      factualRezaltValue.bottomAnchor, constant: topOffset),
            factualRezaltProcent.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset),
            factualRezaltProcent.widthAnchor.constraint(equalToConstant: 70),
            
            
            // возможный доход лейбл
            factualRezaltLabelOnChart.topAnchor.constraint(equalTo:      factualRezaltLabel.bottomAnchor, constant: topOffset),
            factualRezaltLabelOnChart.leadingAnchor.constraint(equalTo:  backgrondShapeCell.leadingAnchor, constant: leftOffset),
            factualRezaltLabelOnChart.trailingAnchor.constraint(equalTo: factualRezaltProcent.leadingAnchor, constant: rightOffset),
        ])
    }
    
    //MARK: СТРОКА 10
    private func the9thLine() {
        
        var labelTextStopProfin = UILabel()
        labelTextStopProfin = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        labelTextStopProfin.text = " Установлены ли?"
        labelTextStopProfin.textAlignment = .center
        labelTextStopProfin.topAnchor.constraint(equalTo: factualRezaltProcent.bottomAnchor, constant: topOffset).isActive = true
        labelTextStopProfin.centerXAnchor.constraint(equalTo: backgrondShapeCell.centerXAnchor).isActive = true
        labelTextStopProfin.widthAnchor.constraint(equalToConstant: 200).isActive = true
        
        
        setStop         = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        setStopButton   = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        setProfit       = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        setProfitButton = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        
        setStop.text = " стоп-лосс?"
        setProfit.text = " тейк-профит?"
        
        setStopButton.text = "нет"
        setStopButton.text = main?.setStopButton
        setStopButton.backgroundColor = .red
        setStopButton.textAlignment = .center
        setStopButton.isUserInteractionEnabled = true
        setStopButton.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapSetStop)))
        
        if setStopButton.text == "да" {
            setStopButton.backgroundColor = .green
        } else {
            setStopButton.backgroundColor = .red
        }
    
        
        setProfitButton.text = "нет"
        setProfitButton.text = main?.setProfitButton
        setProfitButton.backgroundColor = .red
        setProfitButton.textAlignment = .center
        setProfitButton.isUserInteractionEnabled = true
        setProfitButton.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapSetProfit)))
        
        if setProfitButton.text == "да" {
            setProfitButton.backgroundColor = .green
        } else {
            setProfitButton.backgroundColor = .red
        }

        // обьем входа лейбл
        NSLayoutConstraint.activate([
            setStop.topAnchor.constraint(equalTo: labelTextStopProfin.bottomAnchor, constant: topOffset),
            setStop.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            setStop.widthAnchor.constraint(equalToConstant: 110),
            
        ])
        
        // обьем входа текст
        NSLayoutConstraint.activate([
            setStopButton.topAnchor.constraint(equalTo: labelTextStopProfin.bottomAnchor, constant: topOffset),
            setStopButton.leadingAnchor.constraint(equalTo: setStop.trailingAnchor, constant: leftOffset),
            setStopButton.widthAnchor.constraint(equalToConstant: 70)
        ])
        
        // плечо текст
        NSLayoutConstraint.activate([
            setProfitButton.topAnchor.constraint(equalTo: labelTextStopProfin.bottomAnchor, constant: topOffset),
            setProfitButton.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset),
            setProfitButton.widthAnchor.constraint(equalToConstant: 70)
        ])
        
        // плечо лейбл
        comissionLabel.textAlignment = .center
        NSLayoutConstraint.activate([
            setProfit.topAnchor.constraint(equalTo: labelTextStopProfin.bottomAnchor, constant: topOffset),
            setProfit.leadingAnchor.constraint(equalTo: setStopButton.trailingAnchor, constant: leftOffset),
            setProfit.trailingAnchor.constraint(equalTo: setProfitButton.leadingAnchor, constant: rightOffset)
        ])
    }
    @objc func tapSetStop() {
        if setStopButton.backgroundColor == .red {
            setStopButton.text = "да"
            setStopButton.backgroundColor = .green
            print("стоп-лосс да")
        } else {
            setStopButton.text = "нет"
            setStopButton.backgroundColor = .red
            print("стоп-лосс нет")
        }
    
    }
    @objc func tapSetProfit() {
        if setProfitButton.backgroundColor == .red {
            setProfitButton.text = "да"
            setProfitButton.backgroundColor = .green
            print("тейк-профит да")
        } else {
            setProfitButton.text = "нет"
            setProfitButton.backgroundColor = .red
            print("тейк-профит нет")
            
        }
    } ///-------------------------------------------------------------------------------------------------------------------
    
    //MARK: СТРОКА 11
    private func the10thLine() {
        textMistake = factoryUiTextView.textFooting1(addSubview: backgrondShapeCell)
        textMistake.text = " разбор результатов:"
        
        if main?.textMistake == nil {
            textMistake.text = " Разбор результатов сделки:"
        } else {
            textMistake.text = main?.textMistake
        }
         
        textMistake.delegate = self
        NSLayoutConstraint.activate([
            textMistake.topAnchor.constraint(equalTo: setStop.bottomAnchor, constant: topOffset),
            textMistake.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            textMistake.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset),
            
        ])
        
    }
 
    
    
    
    //MARK: СТРОКА 12 - мах незафиксированный убыток
    private func drawDownRiskLAvel(){
        // мах незафиксированный убыток лейбл
        drawDownRiskLavelLbel = factoryLabel.fabricLabel(addSubview: backgrondShapeCell)
        drawDownRiskLavelLbel.text = " мах просадка ниже stop/loss:"
        NSLayoutConstraint.activate([
            drawDownRiskLavelLbel.topAnchor.constraint(equalTo: textMistake.bottomAnchor, constant: topOffset),
            drawDownRiskLavelLbel.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            drawDownRiskLavelLbel.widthAnchor.constraint(equalToConstant: 320)
        ])
        
        //мах незафиксированный убыток значение
        drawDownRiskLavelValue = factoryTextField.fabricTextField(addSubview: backgrondShapeCell)
     //   drawDownRiskLavelValue.text = (main?.drawDownRisk ?? "%") + "%"
        main?.drawDownRisk == nil ? (drawDownRiskLavelValue.text = "%") : (drawDownRiskLavelValue.text = (main?.drawDownRisk ?? "%")  )
      

        drawDownRiskLavelValue.keyboardType = .decimalPad
        NSLayoutConstraint.activate([
            drawDownRiskLavelValue.topAnchor.constraint(equalTo: textMistake.bottomAnchor, constant: topOffset),
            drawDownRiskLavelValue.leadingAnchor.constraint(equalTo: drawDownRiskLavelLbel.trailingAnchor, constant: leftOffset),
            drawDownRiskLavelValue.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset)
        ])
    }
   
    
    //MARK: СТРОКА 13 - мах незафиксированный прибыль
    private func drawUpProfitLAvel(){
        // мах незафиксированный убыток лейбл
        drawUpProfitLbel = factoryLabel.fabricLabel2(addSubview: backgrondShapeCell)
        drawUpProfitLbel.text = " не зафиксированная прибыль\n выше цены закрытия позиции:"
        NSLayoutConstraint.activate([
            drawUpProfitLbel.topAnchor.constraint(equalTo: drawDownRiskLavelValue.bottomAnchor, constant: topOffset),
            drawUpProfitLbel.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            drawUpProfitLbel.widthAnchor.constraint(equalToConstant: 320)
        ])
        
        //мах незафиксированный убыток значение
        drawUpProfitValue = factoryTextField.fabricTextField2(addSubview: backgrondShapeCell)
        main?.drawUpProfit == nil ? (drawUpProfitValue.text = "%") : (drawUpProfitValue.text = (main?.drawUpProfit ?? "%") )

        drawUpProfitValue.keyboardType = .decimalPad
        NSLayoutConstraint.activate([
            drawUpProfitValue.topAnchor.constraint(equalTo: drawDownRiskLavelValue.bottomAnchor, constant: topOffset),
            drawUpProfitValue.leadingAnchor.constraint(equalTo: drawDownRiskLavelLbel.trailingAnchor, constant: leftOffset),
            drawUpProfitValue.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset),
            drawUpProfitValue.bottomAnchor.constraint(equalTo: drawUpProfitLbel.bottomAnchor, constant: 0)
        ])
    }
    
    //MARK: СТРОКА 14 -  15 выбор вида ошибки
    private func choiceMistake() {
        //выбрать ошибку
        choiceMistakeLabel =  UILabel()
        backgrondShapeCell.addSubview(choiceMistakeLabel)
        choiceMistakeLabel.translatesAutoresizingMaskIntoConstraints = false
        choiceMistakeLabel.text = "<   основная допущенная ошибка    >"
        choiceMistakeLabel.backgroundColor = .systemCyan.withAlphaComponent(0.6)
        choiceMistakeLabel.textAlignment = .center
        choiceMistakeLabel.font = .systemFont(ofSize: 16, weight: .black)
        choiceMistakeLabel.topAnchor.constraint(equalTo: drawUpProfitLbel.bottomAnchor, constant: topOffset).isActive = true
        choiceMistakeLabel.centerXAnchor.constraint(equalTo: backgrondShapeCell.centerXAnchor).isActive = true
        choiceMistakeLabel.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: 20).isActive = true
        choiceMistakeLabel.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: -20).isActive = true
        choiceMistakeLabel.heightAnchor.constraint(equalToConstant: 40).isActive = true
        choiceMistakeLabel.layer.cornerRadius = 20
        choiceMistakeLabel.layer.masksToBounds = true
        choiceMistakeLabel.isUserInteractionEnabled = true
        choiceMistakeLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapChoiceMistake)))
        
        //лейбл отображающ0ий текст ошибки после выбора
        backgrondShapeCell.addSubview(textChoiceMistake)
        textChoiceMistake.translatesAutoresizingMaskIntoConstraints = false
        textChoiceMistake.textColor = .black
        textChoiceMistake.font = .systemFont(ofSize: 16, weight: .black)
        textChoiceMistake.textAlignment = .left
        textChoiceMistake.backgroundColor = UIColor(red: 1, green: 1, blue: 1, alpha: 1) //серый
        textChoiceMistake.layer.masksToBounds = true
        textChoiceMistake.layer.cornerRadius = 5
        textChoiceMistake.numberOfLines = 0
        textChoiceMistake.lineBreakMode = .byWordWrapping
        textChoiceMistake.text = main?.allMistakes
        NSLayoutConstraint.activate([
            textChoiceMistake.topAnchor.constraint(equalTo: choiceMistakeLabel.bottomAnchor, constant: topOffset),
            textChoiceMistake.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset),
            textChoiceMistake.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset),
           
        ])
        
        //MARK: НАСТРОЙКА ВЫЗЖАЮЩЕГО  МЕНЮ ВЫБОРА ОШИБОК
        //вью содержащая пункты выбора ошибки
        view.addSubview(viewCardChoiseMistake)
        viewCardChoiseMistake.translatesAutoresizingMaskIntoConstraints = false
        viewCardChoiseMistake.backgroundColor  = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 0.9)
        viewCardChoiseMistake.layer.cornerRadius = 30
        viewCardChoiseMistake.topAnchor.constraint(equalTo: view.topAnchor, constant: 80).isActive = true
        viewCardChoiseMistake.leadingAnchor.constraint(equalTo: view.trailingAnchor, constant: 50).isActive = true
        viewCardChoiseMistake.widthAnchor.constraint(equalToConstant: view.frame.width - 14).isActive = true
        viewCardChoiseMistake.heightAnchor.constraint(equalToConstant: view.frame.height - 180).isActive = true
        viewCardChoiseMistake.isUserInteractionEnabled = true
        viewCardChoiseMistake.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapViewMenuChoiseMistake)))
        viewCardChoiseMistake.isHidden = true   // MARK: скрыл пока не нажата кнопка
        
        //cкрол на viewCardChoiseMistake
        let myScrolChoise = UIScrollView()
        viewCardChoiseMistake.addSubview(myScrolChoise)
        myScrolChoise.translatesAutoresizingMaskIntoConstraints = false
        myScrolChoise.backgroundColor = .clear
        myScrolChoise.topAnchor.constraint(equalTo: viewCardChoiseMistake.topAnchor, constant: 0).isActive = true
        myScrolChoise.bottomAnchor.constraint(equalTo: viewCardChoiseMistake.bottomAnchor, constant: 0).isActive = true
        myScrolChoise.leadingAnchor.constraint(equalTo: viewCardChoiseMistake.leadingAnchor, constant: 0).isActive = true
        myScrolChoise.trailingAnchor.constraint(equalTo: viewCardChoiseMistake.trailingAnchor, constant: 0).isActive = true
        myScrolChoise.alwaysBounceVertical = true
        
        //  контент вью для скролла
       let contentView = UIView()
        myScrolChoise.addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false
        contentView.backgroundColor = .clear
        contentView.topAnchor.constraint(equalTo: myScrolChoise.topAnchor).isActive = true
        contentView.bottomAnchor.constraint(equalTo: myScrolChoise.bottomAnchor, constant: 0).isActive = true
        contentView.leadingAnchor.constraint(equalTo: myScrolChoise.leadingAnchor).isActive = true
        contentView.trailingAnchor.constraint(equalTo: myScrolChoise.trailingAnchor).isActive = true
        contentView.widthAnchor.constraint(equalTo: myScrolChoise.widthAnchor).isActive = true
        contentView.heightAnchor.constraint(equalToConstant: 2000).isActive = true
        
        //  лейбл ошибка 1
        mistake1 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Преждевременный вход (жадность)")
        mistake1.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10).isActive = true
        mistake1.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake1)))
        
        //  лейбл ошибка 2
        mistake2 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Преждевременно закрыл позицию (страх)")
        mistake2.topAnchor.constraint(equalTo: mistake1.bottomAnchor, constant: 5).isActive = true
        mistake2.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake2)))
        
        //  лейбл ошибка 3
        mistake3 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Не установлен stop-loss")
        mistake3.topAnchor.constraint(equalTo: mistake2.bottomAnchor, constant: 5).isActive = true
        mistake3.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake3)))
        
        //  лейбл ошибка 4
        mistake4 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Нужно было оставить часть позиции")
        mistake4.topAnchor.constraint(equalTo: mistake3.bottomAnchor, constant: 5).isActive = true
        mistake4.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake4)))
        
        //  лейбл ошибка 5
        mistake5 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Нужно было зайти в сделку частями")
        mistake5.topAnchor.constraint(equalTo: mistake4.bottomAnchor, constant: 5).isActive = true
        mistake5.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake5)))
        
        //  лейбл ошибка 6
        mistake6 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Невнимательность")
        mistake6.topAnchor.constraint(equalTo: mistake5.bottomAnchor, constant: 5).isActive = true
        mistake6.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake6)))
        
        //  лейбл ошибка 7
        mistake7 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Не проанализированы все тайм фреймы")
        mistake7.topAnchor.constraint(equalTo: mistake6.bottomAnchor, constant: 5).isActive = true
        mistake7.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake7)))
        
        //  лейбл ошибка 8
        mistake8 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Не была закрыта позиция после достижения цели или появления оснований")
        mistake8.topAnchor.constraint(equalTo: mistake7.bottomAnchor, constant: 5).isActive = true
        mistake8.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake8)))
        
        //  лейбл ошибка 9
        mistake9 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Была прибыль, но получилсяя убыток, не переставлен стоп в безубыток")
        mistake9.topAnchor.constraint(equalTo: mistake8.bottomAnchor, constant: 5).isActive = true
        mistake9.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake9)))
        
        //  лейбл ошибка 10
        mistake10 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Выполнен переворот позиции на эмoциях")
        mistake10.topAnchor.constraint(equalTo: mistake9.bottomAnchor, constant: 5).isActive = true
        mistake10.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake10)))
        
        //  лейбл ошибка 11
        mistake11 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Вход в памп (ракету) на эмоциях")
        mistake11.topAnchor.constraint(equalTo: mistake10.bottomAnchor, constant: 5).isActive = true
        mistake11.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake11)))
        
        //  лейбл ошибка 12
        mistake12 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Неправильно расчитан риск в сделке")
        mistake12.topAnchor.constraint(equalTo: mistake11.bottomAnchor, constant: 5).isActive = true
        mistake12.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake12)))
        
        //  лейбл ошибка 13
        mistake13 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Не было поджатия цены к уровню")
        mistake13.topAnchor.constraint(equalTo: mistake12.bottomAnchor, constant: 5).isActive = true
        mistake13.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake13)))
        
        //  лейбл ошибка 14
        mistake14 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Интуитивный вход в сделку или на эмоциях, без оснований")
        mistake14.topAnchor.constraint(equalTo: mistake13.bottomAnchor, constant: 5).isActive = true
        mistake14.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake14)))
        
        //  лейбл ошибка 15
        mistake15 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Поздняя или преждевременная отработка ретеста")
        mistake15.topAnchor.constraint(equalTo: mistake14.bottomAnchor, constant: 5).isActive = true
        mistake15.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake15)))
        
        //  лейбл ошибка 16
        mistake16 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Торговля в уставшем, нестабильном эмоциональном состоянии")
        mistake16.topAnchor.constraint(equalTo: mistake15.bottomAnchor, constant: 5).isActive = true
        mistake16.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake16)))
        
        //  лейбл ошибка 17
        mistake17 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Не был установлен stop-profit")
        mistake17.topAnchor.constraint(equalTo: mistake16.bottomAnchor, constant: 5).isActive = true
        mistake17.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake17)))
        
        //  лейбл ошибка 18
        mistake18 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Некачественный анализ поводырей или торговля против поводыря")
        mistake18.topAnchor.constraint(equalTo: mistake17.bottomAnchor, constant: 5).isActive = true
        mistake18.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake18)))
        
        //  лейбл ошибка 19
        mistake19 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Упущен новостной фон")
        mistake19.topAnchor.constraint(equalTo: mistake18.bottomAnchor, constant: 5).isActive = true
        mistake19.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake19)))
        
        //  лейбл ошибка 20
        mistake20 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Некачественный анализ объемов")
        mistake20.topAnchor.constraint(equalTo: mistake19.bottomAnchor, constant: 5).isActive = true
        mistake20.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake20)))
        
        //  лейбл ошибка 21
        mistake21 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Не учтены зоны ликвидаций stop-loss (механика рынка)")
        mistake21.topAnchor.constraint(equalTo: mistake20.bottomAnchor, constant: 5).isActive = true
        mistake21.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake21)))
        
        //  лейбл ошибка 22
        mistake22 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Не плноценный анализ всех тайм фреймов")
        mistake22.topAnchor.constraint(equalTo: mistake21.bottomAnchor, constant: 5).isActive = true
        mistake22.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake22)))
        
        //  лейбл ошибка 23
        mistake23 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Торговля после плохой или очень прибыльной сделки")
        mistake23.topAnchor.constraint(equalTo: mistake22.bottomAnchor, constant: 5).isActive = true
        mistake23.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake23)))
        
        //  лейбл ошибка 24
        mistake24 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Торговля после нарушения дневного риска")
        mistake24.topAnchor.constraint(equalTo: mistake23.bottomAnchor, constant: 5).isActive = true
        mistake24.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake24)))
        
        //  лейбл ошибка 25
        mistake25 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Повышенное торговое плечо")
        mistake25.topAnchor.constraint(equalTo: mistake24.bottomAnchor, constant: 5).isActive = true
        mistake25.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake25)))

        //  лейбл ошибка 26
        mistake26 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Вход в ”первую попавшуюся сделку”")
        mistake26.topAnchor.constraint(equalTo: mistake25.bottomAnchor, constant: 5).isActive = true
        mistake26.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake26)))
        
        //  лейбл ошибка 27
        mistake27 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Торговля по советам других")
        mistake27.topAnchor.constraint(equalTo: mistake26.bottomAnchor, constant: 5).isActive = true
        mistake27.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake27)))
        
        //  лейбл ошибка 28
        mistake28 = factoryLabel.fabricLabelForChoiceMistakes(addSubview: contentView, text: "  Плохой анализ общего наратива рынка или поведения цены инструмента")
        mistake28.topAnchor.constraint(equalTo: mistake27.bottomAnchor, constant: 5).isActive = true
        mistake28.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapMistake28)))
        
    }
    @objc func tapViewMenuChoiseMistake() {
         print("нажата карточка выбора ошибок")
    }
    
    @objc func tapMistake1() {
        animaded.myStandardAnimatedSort(for: mistake1)
         print("нажата ошибка 1")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Преждевременный вход (жадность)"
        }
    }
    @objc func tapMistake2() {
        animaded.myStandardAnimatedSort(for: mistake2)
         print("нажата ошибка 2")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Преждевременно закрыл позицию (страх)"
        }
    }
    @objc func tapMistake3() {
        animaded.myStandardAnimatedSort(for: mistake3)
         print("нажата ошибка 3")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Не установлен stop-loss"
        }
    }
    @objc func tapMistake4() {
        animaded.myStandardAnimatedSort(for: mistake4)
         print("нажата ошибка 4")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Нужно было оставить часть позиции"
        }
    }
    @objc func tapMistake5() {
        animaded.myStandardAnimatedSort(for: mistake5)
         print("нажата ошибка 5")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Нужно было зайти в сделку частями"
        }
    }
    @objc func tapMistake6() {
        animaded.myStandardAnimatedSort(for: mistake6)
         print("нажата ошибка 6")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Невнимательность"
        }
    }
    @objc func tapMistake7() {
        animaded.myStandardAnimatedSort(for: mistake7)
         print("нажата ошибка 7")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Не проанализированы все тайм фреймы"
        }
    }
    @objc func tapMistake8() {
        animaded.myStandardAnimatedSort(for: mistake8)
         print("нажата ошибка 8")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Не была закрыта позиция после достижения цели или появления оснований"
        }
    }
    @objc func tapMistake9() {
        animaded.myStandardAnimatedSort(for: mistake9)
         print("нажата ошибка 9")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Была прибыль, но получилсяя убыток, не переставлен стоп в безубыток"
        }
    }
    @objc func tapMistake10() {
        animaded.myStandardAnimatedSort(for: mistake10)
         print("нажата ошибка 10")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Выполнен переворот позиции на эмoциях"
        }
    }
    @objc func tapMistake11() {
        animaded.myStandardAnimatedSort(for: mistake11)
         print("нажата ошибка 11")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Вход в памп (ракету) на эмоциях"
        }
    }
    @objc func tapMistake12() {
        animaded.myStandardAnimatedSort(for: mistake12)
         print("нажата ошибка 12")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Неправильно расчитан риск в сделке"
        }
    }
    @objc func tapMistake13() {
        animaded.myStandardAnimatedSort(for: mistake13)
         print("нажата ошибка 13")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Не было поджатия цены к уровню"
        }
    }
    @objc func tapMistake14() {
        animaded.myStandardAnimatedSort(for: mistake14)
         print("нажата ошибка 14")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Интуитивный вход в сделку или на эмоциях, без оснований"
        }
    }
    @objc func tapMistake15() {
        animaded.myStandardAnimatedSort(for: mistake15)
         print("нажата ошибка 15")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Поздняя или преждевременная отработка ретеста"
        }
    }
    @objc func tapMistake16() {
        animaded.myStandardAnimatedSort(for: mistake16)
         print("нажата ошибка 16")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Торговля в уставшем, нестабильном эмоциональном состоянии"
        }
    }
    @objc func tapMistake17() {
        animaded.myStandardAnimatedSort(for: mistake17)
         print("нажата ошибка 17")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Не был установлен stop-profit"
        }
    }
    @objc func tapMistake18() {
        animaded.myStandardAnimatedSort(for: mistake18)
         print("нажата ошибка 18")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Некачественный анализ поводырей или торговля против поводыря"
        }
    }
    @objc func tapMistake19() {
        animaded.myStandardAnimatedSort(for: mistake19)
         print("нажата ошибка 19")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Упущен новостной фон"
        }
    }
    @objc func tapMistake20() {
        animaded.myStandardAnimatedSort(for: mistake20)
         print("нажата ошибка 20")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Некачественный анализ объемов"
        }
    }
    @objc func tapMistake21() {
        animaded.myStandardAnimatedSort(for: mistake21)
         print("нажата ошибка 21")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Не учтены зоны ликвидаций stop-loss (механика рынка)"
        }
    }
    @objc func tapMistake22() {
        animaded.myStandardAnimatedSort(for: mistake22)
         print("нажата ошибка 22")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Не плноценный анализ всех тайм фреймов"
        }
    }
    @objc func tapMistake23() {
        animaded.myStandardAnimatedSort(for: mistake23)
         print("нажата ошибка 23")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Торговля после плохой или очень прибыльной сделки"
        }
    }
    @objc func tapMistake24() {
        animaded.myStandardAnimatedSort(for: mistake24)
         print("нажата ошибка 24")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Торговля после нарушения дневного риска"
        }
    }
    @objc func tapMistake25() {
        animaded.myStandardAnimatedSort(for: mistake25)
         print("нажата ошибка 25")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Повышенное торговое плечо"
        }
    }
    @objc func tapMistake26() {
        animaded.myStandardAnimatedSort(for: mistake26)
         print("нажата ошибка 26")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = "  Вход в ”первую попавшуюся сделку”"
        }
    }
    @objc func tapMistake27() {
        animaded.myStandardAnimatedSort(for: mistake27)
         print("нажата ошибка 27")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Вход в ”первую попавшуюся сделку”"
        }
    }
    @objc func tapMistake28() {
        animaded.myStandardAnimatedSort(for: mistake28)
         print("нажата ошибка 28")
        animateHiddenMenuMistakes()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5 ) {
            self.textChoiceMistake.text = " Плохой анализ общего наратива рынка или поведения цены инструмента"
        }
    }
    
    
    // действие при нажатии на основная допущенная ошибка
    @objc func tapChoiceMistake() {
        print("проверка нажатия на выбор ошибки")
        if valueChek == 0 {
            viewCardChoiseMistake.isHidden = false      // MARK: показал
            animaded.myStandardAnimated(for: viewCardChoiseMistake) // делает крутой пружинный эффект
            upMenuChoiseMistake()
        } else {
            animateHiddenMenuMistakes()
        }
    }
    
    //MARK: показать меню выбора ошибок
    private func upMenuChoiseMistake() {
        valueChek = 1
        UIView.animate(withDuration: 0.5,
                       delay: 0,
                       usingSpringWithDamping: 0.7, // Чем ниже, тем более "пружинистая" анимация
                       initialSpringVelocity: 0.5,  // Начальная скорость анимации
                       options: [],
                       animations: { [self] in
                       
            self.viewCardChoiseMistake.center = CGPoint(x: self.view.center.x ,
                                                   y: self.view.center.y  )
            
            self.view.layoutIfNeeded()
        })
        
        
    }
    
//MARK: спрятать меню выбора ошибок
    private func downMenuChoiseMistake() {
        valueChek = 0
        print("убрать меню ошибок")
        UIView.animate(withDuration: 0.5,
                       delay: 0,
                       usingSpringWithDamping: 0.7, // Чем ниже, тем более "пружинистая" анимация
                       initialSpringVelocity: 0.5,  // Начальная скорость анимации
                       options: [],
                       animations: { [self] in
                                    
            self.viewCardChoiseMistake.center = CGPoint(x: self.view.center.x + 800 ,
                                                   y: self.view.center.y  )
            
            self.view.layoutIfNeeded()
        })
        
    }
    
    //MARK: сперва анимирует шейп меню, потом пряет его вправо, потом скрывает
    private func animateHiddenMenuMistakes() {
        self.animaded.myStandardAnimated(for: self.viewCardChoiseMistake)  // делает  пружинный эффект уменьшения
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2 ) {
            self.downMenuChoiseMistake()                                   // после анимации убираю шейп вправо
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4 ) {
            self.viewCardChoiseMistake.isHidden = true                     // после уборки скрываю, так как он конфликтует с buttonAddPhotoLeft (это рамка когда нет фото в слайдере)
        }
    }
    
    
    //MARK: СТРОКА 16 - кнопка назад
    private func setButtonSave(){
        
        backgrondShapeCell.addSubview(buttonSave)
        
        let image = UIImage(systemName: "chevron.left")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 20, weight: .regular))
        buttonSave.setImage(image, for: .normal)
        buttonSave.setTitle("назад", for: .normal)
        buttonSave.layer.cornerRadius = 15
        buttonSave.tintColor = .white.withAlphaComponent(1)
        buttonSave.titleLabel?.font = .systemFont(ofSize: 20)
        buttonSave.backgroundColor = .clear
        animaded.myStandardAnimated(for: buttonSave)
        
        buttonSave.translatesAutoresizingMaskIntoConstraints = false
        
        buttonSave.topAnchor.constraint(equalTo: textChoiceMistake.bottomAnchor, constant: 5).isActive = true
        buttonSave.bottomAnchor.constraint(equalTo:   backgrondShapeCell.bottomAnchor, constant: -10).isActive = true
        buttonSave.leadingAnchor.constraint(equalTo: backgrondShapeCell.leadingAnchor, constant: leftOffset).isActive = true
        buttonSave.heightAnchor.constraint(equalToConstant: 30).isActive = true
        buttonSave.widthAnchor.constraint(equalToConstant: 100).isActive = true
   
    }
    
    // MARK: нажал кнопку назад - сохраняет их изменения в текст полях, и выход на предыдущий экран
    lazy var actionSave = UIAction { _ in
        
        self.saveContentCellINCoeData() // сохранил все данные всего поста и текстовые поля и фото
        
       // self.navigationController?.popViewController(animated: true) // выход на предыдущ экран
        let nextVC = MainTapeViewController()
        self.navigationController?.pushViewController(nextVC, animated: true)
       
    }
    
 
    
    private func information(){
        backgrondShapeCell.addSubview(infoButton)
        
        let image = UIImage(systemName: "info")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 20, weight: .regular))
        infoButton.setImage(image, for: .normal)
        infoButton.setTitle("инфо", for: .normal)
        infoButton.layer.cornerRadius = 15
        infoButton.tintColor = .white.withAlphaComponent(1)
        infoButton.titleLabel?.font = .systemFont(ofSize: 18)
        infoButton.backgroundColor = .clear

        infoButton.translatesAutoresizingMaskIntoConstraints = false
        
        infoButton.bottomAnchor.constraint(equalTo:   backgrondShapeCell.bottomAnchor, constant: -10).isActive = true
        infoButton.trailingAnchor.constraint(equalTo: backgrondShapeCell.trailingAnchor, constant: rightOffset).isActive = true
        infoButton.heightAnchor.constraint(equalToConstant: 30).isActive = true
        infoButton.widthAnchor.constraint(equalToConstant: 100).isActive = true
        
        infoButton.addTarget(self, action: #selector(tapInfo), for: .touchUpInside)
    }
    // MARK: нажал info
    @objc func tapInfo(){
        print("нажал инфо низ")
        animaded.myStandardAnimated(for: infoButton)
        upInfo()
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    // MARK: кнопка калькулятор + сам калькулятор
    private func calculateVolume(){
        let buttonCalculate = UIButton()
        backgrondShapeCell.addSubview(buttonCalculate)
        
        buttonCalculate.setTitle("калькулятор позиции", for: .normal)
        buttonCalculate.layer.cornerRadius = 15
        buttonCalculate.tintColor = .white
        buttonCalculate.titleLabel?.font = .systemFont(ofSize: 16)
        buttonCalculate.backgroundColor = .gray.withAlphaComponent(0.5)
        animaded.myStandardAnimated(for: buttonCalculate)
        
        buttonCalculate.translatesAutoresizingMaskIntoConstraints = false
        
        buttonCalculate.topAnchor.constraint(equalTo: textChoiceMistake.bottomAnchor, constant: 5).isActive = true
        buttonCalculate.bottomAnchor.constraint(equalTo:   backgrondShapeCell.bottomAnchor, constant: -10).isActive = true
        buttonCalculate.centerXAnchor.constraint(equalTo: backgrondShapeCell.centerXAnchor).isActive = true
        buttonCalculate.heightAnchor.constraint(equalToConstant: 30).isActive = true
        buttonCalculate.widthAnchor.constraint(equalToConstant: 180).isActive = true
        buttonCalculate.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(tapCalculate)))
        
        
        //MARK: НАСТРОЙКА ВЫЗЖАЮЩЕГО  МЕНЮ calculate
        //вью содержащая пункты выбора ошибки
       
        view.addSubview(viewCalculate)
        viewCalculate.translatesAutoresizingMaskIntoConstraints = false
        viewCalculate.backgroundColor  = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 0.9)
        viewCalculate.layer.cornerRadius = 30
        viewCalculate.topAnchor.constraint(equalTo: view.topAnchor, constant: 80).isActive = true
        viewCalculate.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 7).isActive = true
        viewCalculate.widthAnchor.constraint(equalToConstant: view.frame.width - 14).isActive = true
      //  viewCalculate.heightAnchor.constraint(equalToConstant: view.frame.height - 160).isActive = true
        viewCalculate.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -20).isActive = true
        viewCalculate.isUserInteractionEnabled = true
        viewCalculate.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapViewCalculate)))
        viewCalculate.isHidden = true   // MARK: скрыл пока не нажата кнопка
        
        //лейбл топ
        let topLabel = factoryLabel.fabricLabelForStatistiks(addSubview: viewCalculate)
        topLabel.text = "КАЛЬКУЛЯТОР РАСЧЕТА\nОБЪЕМА ПОЗИЦИИ\nС СОБЛЮДЕНИЕМ РИСКА"
        topLabel.topAnchor.constraint(equalTo: viewCalculate.topAnchor, constant: 0).isActive = true
        topLabel.centerXAnchor.constraint(equalTo: viewCalculate.centerXAnchor).isActive = true
        
        //введите размр вашего депозита
        let sizeDepoLabel = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCalculate)
        sizeDepoLabel.text = "Размер вашего депозита:"
        sizeDepoLabel.topAnchor.constraint(equalTo: topLabel.bottomAnchor, constant: 20).isActive = true
        sizeDepoLabel.leadingAnchor.constraint(equalTo: viewCalculate.leadingAnchor, constant: 10).isActive = true
        
        //ввод значения депо
        sizeDepo = factoryTextField.fabricTextFieldForForecast(addSubview: viewCalculate)
        sizeDepo.topAnchor.constraint(equalTo: sizeDepoLabel.bottomAnchor, constant: 5).isActive = true
        sizeDepo.leadingAnchor.constraint(equalTo: viewCalculate.leadingAnchor, constant: 10).isActive = true
        sizeDepo.trailingAnchor.constraint(equalTo: viewCalculate.trailingAnchor, constant: -10).isActive = true
       
        
        //текст
        let riskLabel = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCalculate)
        riskLabel.text = "Риск на сделку в % от депозита:"
        riskLabel.topAnchor.constraint(equalTo: sizeDepo.bottomAnchor, constant: 20).isActive = true
        riskLabel.leadingAnchor.constraint(equalTo: viewCalculate.leadingAnchor, constant: 10).isActive = true
        
        
        //ввод
        riskValue = factoryTextField.fabricTextFieldForForecast(addSubview: viewCalculate)
        riskValue.topAnchor.constraint(equalTo: riskLabel.bottomAnchor, constant: 5).isActive = true
        riskValue.leadingAnchor.constraint(equalTo: viewCalculate.leadingAnchor, constant: 10).isActive = true
        riskValue.trailingAnchor.constraint(equalTo: viewCalculate.trailingAnchor, constant: -10).isActive = true
        
        //текст
        let priceInter = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCalculate)
        priceInter.text = "Цена входа в сделку:"
        priceInter.topAnchor.constraint(equalTo: riskValue.bottomAnchor, constant: 20).isActive = true
        priceInter.leadingAnchor.constraint(equalTo: viewCalculate.leadingAnchor, constant: 10).isActive = true
        
        //ввод
        priceInterValue = factoryTextField.fabricTextFieldForForecast(addSubview: viewCalculate)
        priceInterValue.topAnchor.constraint(equalTo: priceInter.bottomAnchor, constant: 5).isActive = true
        priceInterValue.leadingAnchor.constraint(equalTo: viewCalculate.leadingAnchor, constant: 10).isActive = true
        priceInterValue.trailingAnchor.constraint(equalTo: viewCalculate.trailingAnchor, constant: -10).isActive = true
        
        //текст
        let priceStopLabel = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCalculate)
        priceStopLabel.text = "Цена установки stop-loss:"
        priceStopLabel.topAnchor.constraint(equalTo: priceInterValue.bottomAnchor, constant: 20).isActive = true
        priceStopLabel.leadingAnchor.constraint(equalTo: viewCalculate.leadingAnchor, constant: 10).isActive = true
        
        
        
        //ввод
        priceStopValue = factoryTextField.fabricTextFieldForForecast(addSubview: viewCalculate)
        priceStopValue.topAnchor.constraint(equalTo: priceStopLabel.bottomAnchor, constant: 5).isActive = true
        priceStopValue.leadingAnchor.constraint(equalTo: viewCalculate.leadingAnchor, constant: 10).isActive = true
        priceStopValue.trailingAnchor.constraint(equalTo: viewCalculate.trailingAnchor, constant: -10).isActive = true
             
        //текст
        let armLabel = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCalculate)
        armLabel.text = "Используемое торговое плечо:"
        armLabel.topAnchor.constraint(equalTo: priceStopValue.bottomAnchor, constant: 20).isActive = true
        armLabel.leadingAnchor.constraint(equalTo: viewCalculate.leadingAnchor, constant: 10).isActive = true

        //ввод
        armCalcValue = factoryTextField.fabricTextFieldForForecast(addSubview: viewCalculate)
        armCalcValue.topAnchor.constraint(equalTo: armLabel.bottomAnchor, constant: 5).isActive = true
        armCalcValue.leadingAnchor.constraint(equalTo: viewCalculate.leadingAnchor, constant: 10).isActive = true
        armCalcValue.trailingAnchor.constraint(equalTo: viewCalculate.trailingAnchor, constant: -10).isActive = true

        //результаты расчета value
        resultSummDepozit = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: viewCalculate)
        resultSummDepozit.numberOfLines = 0
        
        resultSummDepozit.text = "Итого:\nОБЪЕМ ВХОДА = " + String(rezaltVolumeDepozit) + "$\nУБЫТОК СОСТАВИТ = " + String(rezalLoss) + "$\nУБЫТОК ОТ ДЕПОЗИТА =" + String(rezaltProcentLoss) + "%" + "\nПЛЕЧО = " + String(rezaltArm) + "\n\nПРОЦЕНТ ПО ГРАФИКУ\nОТ ЦЕНЫ ВХОДА\nДО СТОП-ЛОССА = " + String(rezaltProcentToLoss) + "%"
        
        resultSummDepozit.font = .systemFont(ofSize: 18, weight: .black)
        resultSummDepozit.topAnchor.constraint(equalTo: armCalcValue.bottomAnchor, constant: 10).isActive = true
        resultSummDepozit.leadingAnchor.constraint(equalTo: viewCalculate.leadingAnchor, constant: 10).isActive = true
        forecastViewController.changeCollorIsNumberInString(myUILabel: resultSummDepozit, fontSize: 22, collor: .systemYellow)

        // кнопка внизу = назад
        viewCalculate.addSubview(buttonBack2)
        
        let image = UIImage(systemName: "chevron.left")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 20, weight: .regular))
        buttonBack2.setImage(image, for: .normal)
        buttonBack2.setTitle("назад", for: .normal)
        buttonBack2.layer.cornerRadius = 15
        buttonBack2.tintColor = .white.withAlphaComponent(1)
        buttonBack2.titleLabel?.font = .systemFont(ofSize: 20)
        buttonBack2.backgroundColor = .clear
        animaded.myStandardAnimated(for: buttonBack2)

        buttonBack2.translatesAutoresizingMaskIntoConstraints = false
        
        buttonBack2.leadingAnchor.constraint(equalTo: viewCalculate.leadingAnchor, constant: 5).isActive = true
        buttonBack2.bottomAnchor.constraint(equalTo:   viewCalculate.bottomAnchor, constant: -10).isActive = true
        buttonBack2.heightAnchor.constraint(equalToConstant: 30).isActive = true
        buttonBack2.widthAnchor.constraint(equalToConstant: 100).isActive = true
        
        buttonBack2.addTarget(self, action: #selector(tapButtonCalculate), for: .touchUpInside)
        
    }
    
    @objc func tapButtonCalculate() {
        downMenuCalculate()
        backgrondShapeCell.isHidden = false
    }
      
    // расчет параметров калькулятора обьема позиции
    private func calculateParamiters() {

        let priceEnter =  Double(priceInterValue.text ?? "")
        let priceStop  =  Double(priceStopValue.text ?? "")
        let arm =         Double(armCalcValue.text ?? "")
        let sizeDepozit = Double(sizeDepo.text ?? "")
        let risk =        Double(riskValue.text ?? "")

        let procentMove = ( (priceStop ?? 1) / (priceEnter ?? 1) ) * 100 // процент
        
        let riskOfDepozit = ((risk ?? 1) / (100) ) * (sizeDepozit ?? 1) // убыток
        
        let volume = ((riskOfDepozit * 100) / (100 - procentMove))  / (arm ?? 1)   // обьем входа в позицию

        
        rezaltVolumeDepozit = volume.rounded()
        if rezaltVolumeDepozit.isInfinite { rezaltVolumeDepozit = 1 }
        if rezaltVolumeDepozit.isNaN { rezaltVolumeDepozit = 1 }
        if rezaltVolumeDepozit == 0 { rezaltVolumeDepozit = 1 }
        rezalLoss = riskOfDepozit
        rezaltProcentLoss = risk ?? 0
        rezaltArm = arm ?? 1
        rezaltProcentToLoss = (100 - procentMove)
        
        resultSummDepozit.text = "Итого:\nОБЪЕМ ВХОДА = " + String(rezaltVolumeDepozit) + "$\nУБЫТОК СОСТАВИТ = " + String(rezalLoss) + "$\nУБЫТОК ОТ ДЕПОЗИТА = " + String(rezaltProcentLoss) + "%" + "\nПЛЕЧО = " + String(rezaltArm) + "\n\nПРОЦЕНТ ПО ГРАФИКУ\nОТ ЦЕНЫ ВХОДА\nДО СТОП-ЛОССА = " + String(rezaltProcentToLoss.rounded()) + "%"
        resultSummDepozit.font = .systemFont(ofSize: 18, weight: .black)
        resultSummDepozit.topAnchor.constraint(equalTo: armCalcValue.bottomAnchor, constant: 10).isActive = true
        resultSummDepozit.leadingAnchor.constraint(equalTo: viewCalculate.leadingAnchor, constant: 10).isActive = true
        forecastViewController.changeCollorIsNumberInString(myUILabel: resultSummDepozit, fontSize: 22, collor: .systemYellow)
        
    }
    
  

    
    @objc func tapViewCalculate() {
         print("нажата карточка calculate")
        calculateParamiters()
        view.endEditing(true)
    }
    
    // действие при нажатии на кнопку калькулятор
    @objc func tapCalculate() {
        print("действие при нажатии на кнопку калькулятор")
        if valueChek2 == 0 {
            viewCalculate.isHidden = false      // MARK: показал
            animaded.myStandardAnimated(for: viewCalculate) // делает крутой пружинный эффект
            upMenuCalculate()
            backgrondShapeCell.isHidden = true
        } else {
            animateHiddenCalculate()
            backgrondShapeCell.isHidden = false
        
        }
    }
    
    //MARK: показать калькулятор
    private func upMenuCalculate() {
        valueChek2 = 1
        UIView.animate(withDuration: 0.5,
                       delay: 0,
                       usingSpringWithDamping: 0.7, // Чем ниже, тем более "пружинистая" анимация
                       initialSpringVelocity: 0.5,  // Начальная скорость анимации
                       options: [],
                       animations: { [self] in
                       
            viewCalculate.isHidden = false
            backgrondShapeCell.isHidden = true
           // self.viewCalculate.center = CGPoint(x: self.view.center.x ,
             //                                      y: self.view.center.y  )
            
            self.view.layoutIfNeeded()
        })
        
        
    }
    
//MARK: спрятать калькулятор
    private func downMenuCalculate() {
        valueChek2 = 0
        print("убрать меню ошибок")
        UIView.animate(withDuration: 0.1,
                       delay: 0,
                       usingSpringWithDamping: 0.9, // Чем ниже, тем более "пружинистая" анимация
                       initialSpringVelocity: 0.5,  // Начальная скорость анимации
                       options: [],
                       animations: { [self] in
                                    
            viewCalculate.isHidden = true
            backgrondShapeCell.isHidden = false
    
            
            self.view.layoutIfNeeded()
        })
        
    }
    
    //MARK:  анимирует калькулятор
    private func animateHiddenCalculate() {
        self.animaded.myStandardAnimated(for: self.viewCalculate)  // делает  пружинный эффект уменьшения
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2 ) {
            self.downMenuCalculate()                                   // после анимации убираю шейп вправо
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4 ) {
            self.viewCalculate.isHidden = true                     // после уборки скрываю, так как он конфликтует с buttonAddPhotoLeft (это рамка когда нет фото в слайдере)
        }
    }
    
    
    
    
    
    
    //MARK: НАСТРОЙКА ВЫЗЖАЮЩЕГО  I N F O R M A T I O N   -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
    private func viewCardInfo() {
 
        //вью содержащая пункты выбора ошибки
        view.addSubview(viewCardInformation)
        viewCardInformation.translatesAutoresizingMaskIntoConstraints = false
        viewCardInformation.backgroundColor  = UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 0.95)
        viewCardInformation.layer.cornerRadius = 30
        
        viewCardInformation.topAnchor.constraint(equalTo: view.topAnchor, constant: 110).isActive = true
        viewCardInformation.leadingAnchor.constraint(equalTo: view.trailingAnchor, constant: 50).isActive = true
        
        viewCardInformation.widthAnchor.constraint(equalToConstant: view.frame.width - 2).isActive = true
        viewCardInformation.heightAnchor.constraint(equalToConstant: view.frame.height - 90).isActive = true
        
        viewCardInformation.isUserInteractionEnabled = true
        viewCardInformation.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapCardInfo2)))
        viewCardInformation.isHidden = true   // MARK: скрыл пока не нажата кнопка
        
        //cкрол на viewCardChoiseMistake
        let myScrolChoise = UIScrollView()
        viewCardInformation.addSubview(myScrolChoise)
        myScrolChoise.translatesAutoresizingMaskIntoConstraints = false
        myScrolChoise.backgroundColor = .clear
        myScrolChoise.topAnchor.constraint(equalTo: viewCardInformation.topAnchor, constant: 15).isActive = true
        myScrolChoise.bottomAnchor.constraint(equalTo: viewCardInformation.bottomAnchor, constant: -15).isActive = true
        myScrolChoise.leadingAnchor.constraint(equalTo: viewCardInformation.leadingAnchor, constant: 0).isActive = true
        myScrolChoise.trailingAnchor.constraint(equalTo: viewCardInformation.trailingAnchor, constant: 0).isActive = true
        myScrolChoise.alwaysBounceVertical = true
        
        //  контент вью для скролла
       let contentView = UIView()
        myScrolChoise.addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false
        contentView.backgroundColor = .clear
        contentView.topAnchor.constraint(equalTo: myScrolChoise.topAnchor).isActive = true
        contentView.bottomAnchor.constraint(equalTo: myScrolChoise.bottomAnchor, constant: 0).isActive = true
        contentView.leadingAnchor.constraint(equalTo: myScrolChoise.leadingAnchor).isActive = true
        contentView.trailingAnchor.constraint(equalTo: myScrolChoise.trailingAnchor).isActive = true
        contentView.widthAnchor.constraint(equalTo: myScrolChoise.widthAnchor).isActive = true
        contentView.heightAnchor.constraint(equalToConstant: 6500).isActive = true
        
        let image = UIImage(named: "info100")
        let imageView = UIImageView()
        imageView.image = image
        imageView.contentMode = .scaleAspectFit
        contentView.addSubview(imageView)
        imageView.translatesAutoresizingMaskIntoConstraints = false

        imageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 0).isActive = true
        imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: 0).isActive = true
        imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 0).isActive = true
        imageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 6500).isActive = true
    }
    
    
    @objc func tapCardInfo2() {
         print("нажата карточка info")
        downInfo()
    }
    
    
    
    //MARK: показать экран информации
    private func upInfo() {
        viewCardInformation.isHidden = false
      
        UIView.animate(withDuration: 0.5,
                       delay: 0,
                       usingSpringWithDamping: 0.7, // Чем ниже, тем более "пружинистая" анимация
                       initialSpringVelocity: 0.5,  // Начальная скорость анимации
                       options: [],
                       animations: { [self] in
                       
            self.viewCardInformation.center = CGPoint(x: self.view.center.x ,
                                                   y: self.view.center.y + 30  )
            
            self.view.layoutIfNeeded()
//            DispatchQueue.main.async {
//                self.backgrondShapeCell.isHidden = true
//            }
        })
    }
    
//MARK: спрятать экран информации
    private func downInfo() {
      
        print("спрятать экран информации")
        UIView.animate(withDuration: 0.5,
                       delay: 0,
                       usingSpringWithDamping: 0.7, // Чем ниже, тем более "пружинистая" анимация
                       initialSpringVelocity: 0.5,  // Начальная скорость анимации
                       options: [],
                       animations: { [self] in
                                    
            self.viewCardInformation.center = CGPoint(x: self.view.center.x + 800 ,
                                                   y: self.view.center.y  )
            
            self.view.layoutIfNeeded()
          //  backgrondShapeCell.isHidden = false
        })
    }
    
    //MARK: сперва анимирует экран информации, потом прячет его вправо, потом скрывает
    private func animateInfo() {
        self.animaded.myStandardAnimated(for: self.viewCardInformation)
        // делает  пружинный эффект уменьшения
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2 ) {
            self.downMenuChoiseMistake()                                   // после анимации убираю шейп вправо
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4 ) {
            self.viewCardInformation.isHidden = true                     // после уборки скрываю, так как он конфликтует с buttonAddPhotoLeft (это рамка когда нет фото в слайдере)
        }
    }
 
}


























extension RedactMainTape {
    // MARK: - жест для скрытия клавиатуры при нажатии на любое место экрана
    func hideKeyBoard() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard(_:)))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture) // это все для жеста - убрать клавиатуру
    }
    
    @objc func hideKeyboard(_ sender: UITapGestureRecognizer) {
        view.endEditing(true) // Скрываем клавиатуру при нажатии на экран в любом месте

        animateHiddenMenuMistakes()

    }


    
    // MARK: - свайп вправо - вернуться на предыдущий экран
    func swipeBackVC() {
        let swipeGesture = UISwipeGestureRecognizer(target: self, action: #selector(backVC))
        swipeGesture.direction = .right
        view.addGestureRecognizer(swipeGesture)
    }
    
    @objc func backVC(_ gesture: UISwipeGestureRecognizer) {
        
        let location = gesture.location(in: view)
        
        // жест доступен от левой части экрана + 50
        if location.x < 100 {
            
            print("Свайп вправо распознан от левого края")
            saveContentCellINCoeData()
          //  self.navigationController?.popViewController(animated:  true) // выход на предыдущ экран
            let nextVC = MainTapeViewController()
            navigationController?.pushViewController(nextVC, animated: true)
        }
        
    }
    
}


extension RedactMainTape {
    
    func upTextForKeyboard(){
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
            self.scrolView.contentInset.bottom = keyboardHeight + 50
            self.scrolView.verticalScrollIndicatorInsets.top = keyboardHeight + 50
        }
    }
    
    
    //MARK: скрытиe клавиатуры       возврат ленты после скрытия клавиатуры
    @objc func keyboardWillHide(_ notification: Notification) {
        UIView.animate(withDuration: 0.3) {
            print("проверк убрал клавиатуру ")
            self.scrolView.contentInset.bottom = 0
            self.scrolView.verticalScrollIndicatorInsets.top = 0
            
            self.settingAllFields()
  
        }
    }
    
    
    
    //MARK: настройки логики цвета и содержимого полей текста
    func settingAllFields() {
        
        // функция вычисляет цвет фона поля риск/профит и высчитывает его значение potentialProc
        self.calculateRiskProfit(oblectChange: self.riskOfProfitText, value1: self.riskProc, value2: self.potentialProc)
        
       //   меняю цвет фона ячейки armValue при значении в ячейке больше меньше 3
        self.collorRangeTextBackground(object: self.armValue, valueTextField: self.armValue.text,
                                       above1: 3, collorIfAbove1: .yellow,
                                       above2: 5, collorIfAbove2: .orange,
                                       above3: 7, collorIfAbove3: .black,
                                       collorIfBelow: .green)
        
        //расчет цен выхода при риске и при профите
        self.calculatePriceExit()
        
        // расчет возможного дохода и возможного убытка
        self.calculateMaybeRezalts()
        
        //расчет значения фактического процента
        self.factualProcent()
        
        //установка цвета фона ячеек фактических процентов
        self.chancheCollorFactualProcent()
        
        
    }
    
    //расчет значения фактического процента
    func factualProcent() {
        let depozit = Double(volumeEnterValue.text ?? "") ?? 1
        let rezalt = Double(factualRezaltValue.text ?? "") ?? 1
        let arm = Double(armValue.text ?? "") ?? 1
    //    let priceEnter = Double(priceInterValue.text ?? "") ?? 1
        
        factualRezaltProcent2.text = String(format: "%.1f", ((rezalt / depozit) * 100)) + "%" // % от депозита
        
        factualRezaltProcent.text = String(format: "%.1f" ,(rezalt / (depozit * arm ) * 100 )) + "%" // % по графику
    }
    
    
    //установка цвета фона ячеек фактических процентов
    func chancheCollorFactualProcent() {
       let procent2 = Double(factualRezaltValue.text ?? "") ?? 1
  
        if procent2 < 0 {
            self.factualRezaltProcent.backgroundColor = .red
            self.factualRezaltProcent2.backgroundColor = .red
        } else {
            self.factualRezaltProcent.backgroundColor = .green
            self.factualRezaltProcent2.backgroundColor = .green
        }
    }

    
    // MARK: функция меняет цвет фона UITextField при значениях боьше / меньше 3
    func collorRangeTextBackground( object : UITextField , valueTextField: String?,
                                    above1: Double, collorIfAbove1: UIColor,
                                    above2: Double, collorIfAbove2: UIColor,
                                    above3: Double, collorIfAbove3: UIColor,
                                    collorIfBelow: UIColor ) {
        
        let text = valueTextField
        var arrayString = [""]
        for i in text ?? ""  {
            if Int(String(i)) != nil {
                arrayString.append(String(i))
            }
            let numberString = arrayString.map { String($0) }.joined()
            
            if Int(numberString) ?? 0 > Int(above3) {
                
                print("\(Int(numberString) ?? 0) больше чем \(Int(above3)) ")
                object.backgroundColor = collorIfAbove3
                object.textColor = .white
                
            } else if Int(numberString) ?? 0 > Int(above2) {
                
                print("\(Int(numberString) ?? 0) меньше чем \(Int(above2)) ")
                object.backgroundColor = collorIfAbove2
                object.textColor = .black
                
            } else if Int(numberString) ?? 0 > Int(above1) {
                
                print("\(Int(numberString) ?? 0) меньше чем \(Int(above1)) ")
                object.backgroundColor = collorIfAbove1
                object.textColor = .black
                
        } else {
                
                print("\(Int(numberString) ?? 0) меньше чем \(Int(above1)) ")
                object.backgroundColor = collorIfBelow
            object.textColor = .black
                
            }
        }
    }
    
    // MARK: функция вычисляет цвет фона поля риск/профит и высчитывает его значение
    func calculateRiskProfit( oblectChange:  UITextField , value1:  UITextField, value2: UITextField ) {
        let value1 = Double(value1.text ?? "")
        let value2 = Double(value2.text ?? "")
        
        if let riskValue = value1, let potentialValue = value2 {
            if riskValue != 0 {
                
                let calculate = abs(potentialValue) / abs(riskValue)
                
                print("значение соотношения риска к профиту: \(calculate)")
                oblectChange.text = String(calculate)
                if calculate > 0 {
                    oblectChange.backgroundColor = .green
                } else {
                    oblectChange.backgroundColor = .red
                }
            } else {
                print("введен ноль")
                oblectChange.backgroundColor = .red
                oblectChange.text = "0"
            }
        } else {
            print("не перевелось в инты")
        }
    }
    
    // MARK: функция расчета двух полей цены выхода по риску и по профиту
//    func calculatePriceExit() {
//     
//        let price = Double(priceEnterText.text ?? "")
//        let riskStop = Double(potentialProc.text ?? "")
//        let profitStop = Double(riskProc.text ?? "")
//        
//        let setRisk = (riskStop ?? 0) / 100
//        let setPrise = (price ?? 0)
//        let setProfit = (profitStop ?? 0) / 100
//        let rez1 = ( setPrise - abs(setPrise * setProfit) )
//        let rez2 = ( setPrise + (setPrise * setRisk) )
//        
//        if price != nil {
//            self.stopLossValue.text =  String((rez1 * 100).rounded() / 100)
//            self.stopLossValue.backgroundColor = .yellow.withAlphaComponent(0.7)
//            self.stopProfitValue.text =  String((rez2 * 100).rounded() / 100)
//            self.stopProfitValue.backgroundColor = .yellow.withAlphaComponent(0.7)
//        } else {
//            self.stopLossValue.text = "0"
//            self.stopLossValue.backgroundColor = .white
//            self.stopProfitValue.text = "0"
//            self.stopProfitValue.backgroundColor = .white
//        }
//    }
    func calculatePriceExit() {
        // Используем Decimal для точных вычислений
        guard let priceText = priceEnterText.text,
              let riskText = potentialProc.text,
              let profitText = riskProc.text,
              let price = Decimal(string: priceText),
              let riskStop = Decimal(string: riskText),
              let profitStop = Decimal(string: profitText) else {
            // Если не удалось преобразовать текст в Decimal, устанавливаем значения по умолчанию
            self.stopLossValue.text = "0.0000"
            self.stopLossValue.backgroundColor = .white
            self.stopProfitValue.text = "0.0000"
            self.stopProfitValue.backgroundColor = .white
            return
        }

        let setRisk = riskStop / 100
        let setProfit = profitStop / 100
        let rez1 = price - abs(price * setProfit)
        let rez2 = price + (price * setRisk)

        // Определяем формат в зависимости от значения
        let stopLossText: String
        let stopProfitText: String

        if rez1 > 1.0 {
            stopLossText = String(format: "%.3f", NSDecimalNumber(decimal: rez1).doubleValue)
            stopProfitText = String(format: "%.3f", NSDecimalNumber(decimal: rez2).doubleValue)
        } else {
            stopLossText = String(format: "%.12f", NSDecimalNumber(decimal: rez1).doubleValue)
            stopProfitText = String(format: "%.12f", NSDecimalNumber(decimal: rez2).doubleValue)
        }

        // Устанавливаем значения
        self.stopLossValue.text = stopLossText
        self.stopLossValue.backgroundColor = UIColor.yellow.withAlphaComponent(0.3)
        self.stopProfitValue.text = stopProfitText
        self.stopProfitValue.backgroundColor = UIColor.yellow.withAlphaComponent(0.3)
    }
    
    
    //MARK: расчет возможного дохода и возможного убытка
    func calculateMaybeRezalts() {
        let procc = "%"
        
        let potProcProf = Double(self.potentialProc.text ?? "") ?? 1
        let potProcLoss = Double(self.riskProc.text ?? "") ?? 1
        let arm = Double(armValue.text ?? "") ?? 1
        
        
        
        self.possibleRezaltProcent.text = String(potProcProf * arm) + procc
        self.possibleLossProcent.text = String(potProcLoss * arm) + procc
                
       
        let riskStop = Double(riskProc.text ?? "")  // значение риска %
        let profitStop = Double(potentialProc.text ?? "")  // значение профита  %
        let volume = Double(volumeEnterValue.text ?? "") // значение суммы входа
        let comissions = Double(comissionValue.text ?? "" )  // значение комисии
        let armVal = Double(armValue.text ?? "")   // значение плеча
        
        let setRisk = (riskStop ?? 0) / 100
     
        let setProfit = (profitStop ?? 0) / 100
        let VOLUME = (volume ?? 0)
        let COMISION = (comissions ?? 0) / 100
        let valueArm = (armVal ?? 0)
        
        let LOSS =  (VOLUME * setRisk * valueArm) - (VOLUME * valueArm * COMISION)
       
        let PROFIT =  (VOLUME * setProfit * valueArm) - ((VOLUME * valueArm * COMISION))
        
        possibleRezaltValue.text = String((PROFIT * 100).rounded() / 100) // округляю
        
        possibleLossValue.text = String((LOSS * 100).rounded() / 100)
        
    
    }
    
    
    //MARK: добавляю % в конце строк
    func add(object: UITextField) {
        let procents = "%"
        let objects = object.text ?? ""
        if !objects.hasSuffix(procents)  { //  не содержит ли последний элемент procents = "%" ?
            object.text =  (object.text ?? "") + procents
        }
    }
    
    //MARK: используя текстФилд.делегат = селф ограничиваю ввод разрешенных только этих символов
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            let allowedCharacters = CharacterSet(charactersIn: "0123456789.+-")
            let characterSet = CharacterSet(charactersIn: string)
            return allowedCharacters.isSuperset(of: characterSet)
        }
    
    
    
    
 
}
