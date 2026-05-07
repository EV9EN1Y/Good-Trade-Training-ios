
import UIKit

class RedactNotesViewController: BaseViewController, UINavigationControllerDelegate, UITextViewDelegate, UIScrollViewDelegate {

    private let manager = CoreDataManager.shared // доступ к функциям по базе данных из кор мэнэджера
    var note: Note? // получил доступ к данным из базы данных
    private let animaded = Animated()
    
    private let factoryLabel = FactoryLabel()
 
    let textView = UITextView()
    let titleFild = UITextField()
    

    
    lazy var btn: UIButton = {
          let btn = UIButton(primaryAction: action)
          btn.setTitle("сохранить", for: .normal)
          btn.layer.cornerRadius = 15
          btn.tintColor = .white.withAlphaComponent(1)
          btn.titleLabel?.font = .systemFont(ofSize: 20)
          btn.backgroundColor = .clear
          animaded.myStandardAnimated(for: btn)
          btn.translatesAutoresizingMaskIntoConstraints = false
          return btn
      }()
    
    // нажатие на сохранить
    lazy var action = UIAction { _ in
        if self.note == nil { //сохраняю данные в базу при нажатии на сохранить
            self.manager.addNewNote(title: self.titleFild.text ?? "c1" + " ", text: self.textView.text ?? "c11" + " ")
        } else {
            self.note?.updateNote(newTitle: self.titleFild.text ?? "c2"  + " ", newText: self.textView.text ?? "c22" + " ")
        }
       self.navigationController?.popViewController(animated: true) // выход на предыдущ экран
    }
    
    
    
    lazy var backButton: UIButton = {
            let backButton = UIButton(primaryAction: actionBack)
            let image = UIImage(systemName: "chevron.left")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 20, weight: .regular))
            backButton.setImage(image, for: .normal)
            backButton.setTitle("назад", for: .normal)
            backButton.layer.cornerRadius = 15
            backButton.tintColor = .white.withAlphaComponent(1)
            backButton.titleLabel?.font = .systemFont(ofSize: 20)
            backButton.backgroundColor = .clear
            animaded.myStandardAnimated(for: backButton)
            backButton.translatesAutoresizingMaskIntoConstraints = false
    
            return backButton
        }()
    
    
    lazy var actionBack = UIAction { _ in
        self.navigationController?.popViewController(animated: true)
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 57/255, green: 62/266, blue: 70/255, alpha: 1)
        allCetupObject()
       
        view.addSubview(btn)
        view.addSubview(backButton)
        setConstraint()
         appendHeader()  // добавляет верхнюю шапк
         title = "добавить"
         hideKeyBoard()
        swipeRight()
        
    }
    
    private func  setConstraint() {
        
        NSLayoutConstraint.activate([
            titleFild.topAnchor.constraint(equalTo: view.topAnchor, constant: 170),
                       titleFild.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                       titleFild.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
           
                       textView.topAnchor.constraint(equalTo: titleFild.bottomAnchor, constant: 25),
                       textView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                       textView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
           
                       btn.topAnchor.constraint(equalTo: view.topAnchor, constant: 75),
                       btn.trailingAnchor.constraint(equalTo: textView.trailingAnchor, constant: 8),
                       btn.widthAnchor.constraint(equalToConstant: 120),
                       btn.heightAnchor.constraint(equalToConstant: 40),
           
                       backButton.topAnchor.constraint(equalTo: view.topAnchor, constant: 75),
                       backButton.leadingAnchor.constraint(equalTo: textView.leadingAnchor, constant: -22),
                       backButton.widthAnchor.constraint(equalToConstant: 120),
                       backButton.heightAnchor.constraint(equalToConstant: 40)
        ])
        
    }
   
    func allCetupObject() {
           view.addSubview(textView)
           note?.text == nil ? (textView.text = "\n\n\n") : (textView.text =  note?.text)
           textView.translatesAutoresizingMaskIntoConstraints = false
           textView.setContentCompressionResistancePriority(.required, for: .vertical)
           textView.isScrollEnabled = false
           textView.textContainer.maximumNumberOfLines = 0
           textView.backgroundColor = .white
           textView.font = UIFont.systemFont(ofSize: 16)
           textView.textColor = .black
           textView.delegate = self
           textView.layer.cornerRadius = 8
           textView.clipsToBounds = true
   
           view.addSubview(titleFild)
           note?.title == nil ? (titleFild.text = " ") : (titleFild.text =   note?.title)
           titleFild.translatesAutoresizingMaskIntoConstraints = false
           titleFild.heightAnchor.constraint(equalToConstant: 30).isActive = true
           titleFild.backgroundColor = .white
           titleFild.textColor = .black
           titleFild.layer.cornerRadius = 8
           titleFild.clipsToBounds = true
   
        
        let labelTop88 = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: view)
        labelTop88.text = "Текст"
        labelTop88.bottomAnchor.constraint(equalTo: textView.topAnchor, constant: -2).isActive = true
        labelTop88.leadingAnchor.constraint(equalTo: textView.leadingAnchor, constant: 5).isActive = true
        
        let labelDiscr88 = factoryLabel.fabricLabelForStatistiksDiscription(addSubview: view)
        labelDiscr88.text = "Заголовок"
        labelDiscr88.bottomAnchor.constraint(equalTo: titleFild.topAnchor, constant: -2).isActive = true
        labelDiscr88.leadingAnchor.constraint(equalTo: titleFild.leadingAnchor, constant: 5).isActive = true
        
        
       }
    
    
    // MARK: - жест для скрытия клавиатуры при нажатии на любое место экрана
    func hideKeyBoard() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)  // это все для жеста - убрать клавиатуру
    }

    
    @objc func hideKeyboard() { // функция убирает клавиатуру при нажатии на экран в любом месте
           view.endEditing(true)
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
            if self.note == nil { //сохраняю данные в базу при нажатии на сохранить
              //  self.note?.updateNote(newTitle: self.titleFild.text ?? "ups", newText: self.textView.text)//если путо - создаем новое
                self.manager.addNewNote(title: self.titleFild.text ?? "c1" + " ", text: self.textView.text ?? "c11" + " ")
            } else {
                self.note?.updateNote(newTitle: self.titleFild.text ?? "c2"  + " ", newText: self.textView.text ?? "c22" + " ")
              //  self.manager.addNewNote(title: self.titleFild.text ?? "ups", text: self.textView.text)  // если уже что -то есть - перезаписываем
            }
            
            self.navigationController?.popViewController(animated:  true) // выход на предыдущ экран
        }
    }
}
