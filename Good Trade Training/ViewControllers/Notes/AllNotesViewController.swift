//
//  AllNotesViewController.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 22.10.2024.
//

import UIKit

class AllNotesViewController: BaseViewController, UITableViewDelegate, UITableViewDataSource, UINavigationControllerDelegate {
    
    
    let notesMainTableView = UITableView(frame: .zero, style: .insetGrouped) //заголовки секций (если есть секции) будут немного отступать от краев таблицы, создавая визуальный эффект "вставки"
    
    private let buttonCreateNote = UIButton()
    
    private let manager = CoreDataManager.shared // менеджер имеет доступ ко  всем данныем
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = UIColor(red: 57/255, green: 62/266, blue: 70/255, alpha: 1)
        view.addSubview(notesMainTableView)
        setupNoteTableView()
       
        hideKeyBoard()
        addButtonCreateNote()
        appendHeader()  // добавляет верхнюю шапк
        appendFooter()  // добавляет тапбар снизу
    }
    
    
    
    override func viewWillAppear(_ animated: Bool) {
        notesMainTableView.reloadData()
    }
    //число ячеек
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        manager.notes.count // notes - это массив
    }
    
    // настройка содержимым ячейки
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cellNote = tableView.dequeueReusableCell(withIdentifier: "cellNote", for: indexPath) // переиспольз ячейка
        
        cellNote.textLabel?.translatesAutoresizingMaskIntoConstraints = false
        cellNote.textLabel?.backgroundColor = .systemGray.withAlphaComponent(0.2)
        cellNote.textLabel?.layer.cornerRadius = 8
        cellNote.textLabel?.clipsToBounds  = true
        cellNote.textLabel?.heightAnchor.constraint(equalToConstant: 40).isActive = true
        cellNote.textLabel?.leadingAnchor.constraint(equalTo: cellNote.leadingAnchor, constant: 5).isActive = true
        cellNote.textLabel?.trailingAnchor.constraint(equalTo: cellNote.trailingAnchor, constant: -5).isActive = true
        cellNote.textLabel?.centerYAnchor.constraint(equalTo: cellNote.centerYAnchor).isActive = true
        
        cellNote.textLabel?.text = manager.notes[indexPath.row].title
        
        return cellNote
    }
    
    
    
    // нажатие на ячейку
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = RedactNotesViewController()
        vc.note = manager.notes[indexPath.row]
        navigationController?.pushViewController(vc, animated: true)
    }
    
      // метод удалени ячейки
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let note = manager.notes[indexPath.row]
            note.deleteNote()
            manager.notes.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
    // Метод для изменения текста кнопки удаления
    func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "Удалить"
    }
    
    
    private func setupNoteTableView() {
        notesMainTableView.backgroundColor = .clear
        notesMainTableView.dataSource = self
        notesMainTableView.delegate = self
        notesMainTableView.estimatedRowHeight = UITableView.automaticDimension
        notesMainTableView.translatesAutoresizingMaskIntoConstraints = false
        notesMainTableView.register(UITableViewCell.self, forCellReuseIdentifier: "cellNote")
        title = "заметки"
       
        NSLayoutConstraint.activate([
            notesMainTableView.topAnchor.constraint(equalTo: view.topAnchor, constant: 115),
            notesMainTableView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -70),
            notesMainTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 5),
            notesMainTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -5)
        ])
    }
    
  
    
    private func addButtonCreateNote() {
        view.addSubview(buttonCreateNote)
        buttonCreateNote.backgroundColor = UIColor(red: 12/255, green: 116/266, blue: 119/255, alpha: 1)
        buttonCreateNote.setTitle("добавить заметку", for: .normal)
        buttonCreateNote.translatesAutoresizingMaskIntoConstraints = false
        buttonCreateNote.layer.cornerRadius = 15
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(tapNewNote))
        buttonCreateNote.addGestureRecognizer(tapGesture)
        NSLayoutConstraint.activate([
            buttonCreateNote.bottomAnchor.constraint(equalTo: notesMainTableView.topAnchor, constant: 5),
            buttonCreateNote.centerXAnchor.constraint(equalTo: notesMainTableView.centerXAnchor),
            buttonCreateNote.heightAnchor.constraint(equalToConstant: 40),
            buttonCreateNote.widthAnchor.constraint(equalToConstant: 180)
        ])
    }
    
    @objc func tapNewNote() {
        let nextVC = RedactNotesViewController()
        navigationController?.pushViewController(nextVC, animated: true)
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
    
}
