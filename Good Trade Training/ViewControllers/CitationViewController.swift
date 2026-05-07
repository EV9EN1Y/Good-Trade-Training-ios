//
//  CitationViewController.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 22.10.2024.
//


import UIKit

class CitationViewController: BaseViewController {
    
    let citatLabel = UILabel()
    let imageView = UIImageView() // добавил картинку
    let backgroundLabelView = UIView()
    let clearView = UIView()
    private let redactMainTape = RedactMainTape()
    
    private let animated = Animated()
    let myLineView = UIView()
    
    
    let myLoader = UIImageView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //  view.backgroundColor = .darkGray
        
        
        retunRandomCitateFotLebel()  // Функция возвращает рандом цитату
        
        setupBackgroundImage()  //картинка на фон
        setupBackgroundLabelView() // добавляет черный полупрозрачный фон под текст цитат лейбла
        settingLabel() // Функция настраивает лейбл и добавляет на главное вью
        
        ViewGoNewView()  // добавляет прозрачный слой на весь экран + нажатие = переход на экран mainTapeView
       // ButtonForStartScreen() // добавляет мою кастом на фабрике кнопку
    //    redactMainTape.addPhotoInSliderScroll()
                
        loader()
    }
    
    // MARK: - Эта функция возвращает рандомный элемент из массива цитат и присваивает ее лейблу
    
    func retunRandomCitateFotLebel() {
        let returnRandomCitat = ArrayCitation()
        returnRandomCitat.retunnCitate(forElement: citatLabel ) // forElement -это входной параметр функции в модели, которая менят это входное значение
    }
    
    
    // MARK: - Функция настраивает полупрозрачный вью и добавляет его на главное вью
    func setupBackgroundLabelView() {
        
        backgroundLabelView.backgroundColor = UIColor.black.withAlphaComponent(0.7) // Полупрозрачный черный
        backgroundLabelView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(backgroundLabelView)
        
        NSLayoutConstraint.activate([
            backgroundLabelView.topAnchor.constraint(equalTo: view.topAnchor, constant: 395),
            backgroundLabelView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            backgroundLabelView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            backgroundLabelView.heightAnchor.constraint(equalToConstant: 250) // Высота фона
        ])
        
    }
    
    
    
    // MARK: - прозрачный шейп на весь экран + переход на следующий экран при нажатии

    func ViewGoNewView() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.clearView.backgroundColor = UIColor.white.withAlphaComponent(0)
            self.clearView.frame = self.view.bounds
            self.clearView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            self.view.addSubview(self.clearView)
        }
        
        
        
        // Добавление жеста нажатия
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        clearView.addGestureRecognizer(tapGesture)
        
    }
    
    @objc func handleTap() {
        // Переход на другой экран (push)
        let nextVC = MainTapeViewController()
        navigationController?.pushViewController(nextVC, animated: true) 
    }   

    
    
        
    
    // MARK: - Эта функция настраивает лейбл с цитатой и добавляет на главное вью
    func settingLabel() {
        view.addSubview(citatLabel)
    
        citatLabel.font = UIFont.systemFont(ofSize: 24, weight: .medium) // шрифт
        citatLabel.textColor = UIColor.white
        citatLabel.textAlignment = .center // выравнивание текста
        citatLabel.numberOfLines = 0 // Позволяет UILabel иметь неограниченное количество строк
        citatLabel.lineBreakMode = .byWordWrapping // Переносит текст по словам
        
        citatLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            citatLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 400),
            citatLabel.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -20),
            citatLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 20),
            citatLabel.heightAnchor.constraint(equalToConstant: 250) // Заменено на heightAnchor
        ])
    }
    
    // MARK: - Функция устанавливает картинку вместо фона
    private func setupBackgroundImage() {
        let backgroundImage = UIImage(named: "new") // создал картинку
        
        imageView.image = backgroundImage
        imageView.contentMode = .scaleAspectFill // сохранять соотношение сторон изображения
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(imageView)

        NSLayoutConstraint.activate([
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            imageView.topAnchor.constraint(equalTo: view.topAnchor),
            imageView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        animateBackgroundImage()  // метод Анимации увеличения изображения - фона
    }
    
    private func loader() {
       
        let loader = UIImage(named: "loader")
        myLoader.image = loader
        myLoader.contentMode = .scaleAspectFill
        myLoader.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(myLoader)
        
        myLoader.heightAnchor.constraint(equalToConstant: 45).isActive = true
        myLoader.widthAnchor.constraint(equalToConstant: 45).isActive = true
        
        myLoader.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        myLoader.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -70).isActive = true
        
        
        myLineView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(myLineView)
        myLineView.backgroundColor = .systemBlue.withAlphaComponent(0.7)
        myLineView.layer.cornerRadius = 4
        myLineView.heightAnchor.constraint(equalToConstant: 10).isActive = true
        myLineView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15).isActive = true
        myLineView.widthAnchor.constraint(equalToConstant: 15).isActive = true
        myLineView.topAnchor.constraint(equalTo: myLoader.bottomAnchor, constant: 15).isActive = true
        
        
//        //  анимации вращения лого
//        animated.startRotatingAnimation(for: myLoader)
//        // анимация полоски
//        DispatchQueue.main.async {
//            self.animated.animatedLineChart2(viewObject: self.myLineView, size: 370, mainView: self.view, withDuration: 4)
//        }
        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
//            
//            UIView.animate(withDuration: 1, animations: {
//                    self.myLoader.transform = CGAffineTransform(scaleX: 0.7, y: 0.8)
//                })
//            
//            UIView.animate(withDuration: 2, animations: {
//                self.myLoader.center = CGPoint(x: self.view.center.x ,  y: self.view.center.y + 800 )
//            })
//                
//            UIView.animate(withDuration: 1, animations: {
//                    self.myLineView.transform = CGAffineTransform(scaleX: 0.7, y: 0.8)
//                })
//            
//            UIView.animate(withDuration: 1, animations: {
//                self.myLineView.center = CGPoint(x: self.view.center.x ,  y: self.view.center.y + 800 )
//            })
//                
//            
//            self.view.layoutIfNeeded()
//            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
//                self.myLineView.isHidden = true
//                self.myLoader.isHidden = true
//            }
//        }
    }
    
    
    // MARK: - Функция анимирует изображение на заднем фоне
    private func animateBackgroundImage() {
       
        imageView.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)  // Начальное состояние изображения
        // Анимация
        UIView.animate(withDuration: 70.0, // Длительность анимации сек
                       delay: 0, // Задержка перед началом анимации
                       options: [.curveLinear], // линейно
                       animations: {
            // Увеличение до 1.5 размера и перемещение вниз на 100 по Y
            self.imageView.transform = CGAffineTransform(scaleX: 1.5, y: 1.5).translatedBy(x: 0, y: 100)
        },
                       completion: nil) // Действие после завершения анимации
    }
    
    

    
    /*
    // MARK: - Функция функция добавляет на экран кнопку созданную с помощью фабрики
    func ButtonForStartScreen() {
        let myFirstButton = FactoryButtonAnimation.createButton(text: "111", target: self, action: #selector(emptySelector), for: .touchUpInside) // этой строчкой настроил кнопу

         
        
        view.addSubview(myFirstButton)
        myFirstButton.translatesAutoresizingMaskIntoConstraints = false
        
        // Установка ограничений для центрирования кнопки
        NSLayoutConstraint.activate([
            myFirstButton.centerXAnchor.constraint(equalTo: view.centerXAnchor), // Центрируем по оси X
            myFirstButton.centerYAnchor.constraint(equalTo: view.bottomAnchor , constant: -70), // отступ снизу
            myFirstButton.widthAnchor.constraint(equalToConstant: 110), // Ширина кнопки
            myFirstButton.heightAnchor.constraint(equalToConstant: 60) // Высота кнопки
        ])
    }
    
    
    // MARK: - обработка нажатия кнопки "firsssst" (обработка через презентор)
    
    @objc override func emptySelector() {
        let presenter = CitationPresent() // обратился к классу презентора этого экрана
        presenter.TapButtonOnCitat()      // при нажатии на кнопку передал конманду на выполнение функции
    }                                     // презентору экрана
    */
 
    
    
    
}



