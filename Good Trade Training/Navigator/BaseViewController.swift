//
//  BaseViewController.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 24.10.2024.
//

import UIKit


// буду наследовать от этого класса все свои экраны, чтобы скрыть автоматический таб бар с кнопкой назад
class BaseViewController: UIViewController {
    
  
    var heightMenuView: CGFloat = 71
        var headerHeightConstraint: NSLayoutConstraint!

        func setValue(newValue: CGFloat) {
            heightMenuView = newValue
            // Обновляем высоту хедера
            headerHeightConstraint.constant = heightMenuView

        }

     
    //Установка состояния перед показом контроллера (скрытие навигационной панели вверху - в данном случае - скрытие кнопки "назад"
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    
    
    //Восстановление состояния перед скрытием контроллера (показ навигационной панели)
 //   override func viewWillDisappear(_ animated: Bool) {
 //       super.viewWillDisappear(animated)
 //       navigationController?.setNavigationBarHidden(false, animated: animated)
 //   }
}


var headerHeightConstraint: NSLayoutConstraint!


extension BaseViewController {
    
   
    
    //MARK: - ДОБАВЛЯЕТ ШАПКУ с выпадающим меню НА ЭКРАН
    func appendHeader() {
        let header = MakeHeader(firstClass: self)  // Передаем текущий экземпляр

        header.makeMyHeader()
        addChild(header) // Добавляем как child
        view.addSubview(header.view) // Добавляем view заголовка
        
        header.view.translatesAutoresizingMaskIntoConstraints = false
        
        headerHeightConstraint = header.view.heightAnchor.constraint(equalToConstant: heightMenuView)
        
        // Сохраняем ограничение
        NSLayoutConstraint.activate([
            header.view.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0),
            header.view.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0),
            header.view.topAnchor.constraint(equalTo: view.topAnchor, constant: 0),
            headerHeightConstraint // Добавляем ограничение высоты
        ])
        print("значение в base controll headr \(heightMenuView)")
        header.didMove(toParent: self) // Указываем, что контроллер добавлен
    }
   
    
    
    
    //MARK: - ДОБАВЛЯЕТ ПОДВАЛ НА ЭКРАН
    func appendFooter() {
        let footer = makeFooter()
        footer.makeFooterFunc()
        addChild(footer) // Добавляем как child
        view.addSubview(footer.view) // Добавляем view заголовка
        
        footer.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            footer.view.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: 0),
            footer.view.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0),
            footer.view.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0),
            footer.view.heightAnchor.constraint(equalToConstant: 70)
        ])
        
        footer.didMove(toParent: self) // Указываем, что контроллер добавлен
    }
    
}





/*


//MARK: popToRootViewController
 
navigationController?.popToRootViewController(animated: true)

 // Возврат на первый экран в стеке = Возвращает пользователя на корневой контроллер в стеке навигации. ()



//MARK: popViewController
 
navigationController?.popViewController(animated: true) 
 
 // Возврат на предыдущий экран с анимацией = Удаляет текущий контроллер с вершины стека и возвращает на предыдущий контроллер.


//MARK: pushViewController
 
navigationController?.pushViewController(nextViewController, animated: true)

 // Переход на новый экран с анимацией = Этот метод добавляет указанный контроллер на стек навигации
 // ничего не удаляет - только добавляет новый на стек и переходит к нему


//MARK: popToViewController
if let targetVC = navigationController?.viewControllers.first(where: { $0 is TargetViewController }) {
    navigationController?.popToViewController(targetVC, animated: true)
}   
 // Возвращает на указанный контроллер в стеке навигации и удаляет все экраны выше этого в стеке
 //Что он делает: Этот метод удаляет все контроллеры, находящиеся выше указанного в стеке, и возвращает к нему, а текущий контроллер также будет удалён

 
 //MARK: setViewControllers    = очистить стек и добавить + показать один экран
 Очищение стека
 - Используйте setViewControllers(_:animated:): Если вы хотите сбросить стек и установить только нужный контроллер, вы можете использовать этот метод. Например, после завершения процедуры входа в приложение или после выполнения завершённой задачи:
 
 
*/
