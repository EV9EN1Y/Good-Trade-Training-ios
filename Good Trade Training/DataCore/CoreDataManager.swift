//
//  CoreDataManager.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 11.11.2024.
//

import Foundation
import UIKit
import CoreData

// MARK: CRUD - CREATED READ UPDATE DELETE
class CoreDataManager: NSObject {
    
    var notes = [Note]() // создал экземпляр сущности которая хранит заметки
    
    var mainCell = [MainTapeCell]()  // создал экземпляр сущности которая хранит днные ячейки
    
    var managedObjectContext: NSManagedObjectContext?
    
    static let shared = CoreDataManager() // сингл тон чтобы контексты не смешивались
    // через  CoreDataManager.shared - получаю доступ к свойствам и методам, то есть сразу здесь проинициализировал
    
    
    private override init() {
        super.init()
        DispatchQueue.main.async {
            self.fetchAllNotes()
        }
    }
        
    //MARK: стандартные данные 1 = получил доступ (”создал”) к контейнеру
    // ниже ссылка на контейне и именем "CoreData" - это в самой памяти телефона - с ним медленное взаимодействие
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "CoreDataModel") //-    контейнер (база””)  в памятителефона с именем CoreDataModel
        container.loadPersistentStores ( completionHandler:  { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError(" ошибка полученния данных самого контейнера  \(error), \(error.userInfo)")
            }
        })
        return container // представляет хранилище даных в самой памяти телефона
    }()
    
    //MARK: стандартные данные 2 = получил доступ (”создал”) контекст
    // ниже контекст - это копия данных из памяти - но находится в оперативной памяти и пзволяет оперативно взаимодействовать (слепок базы данных)
    //функция сохраняющая данные из контекста в саму базу данных
    func saveContext() {
        let context = persistentContainer.viewContext  // создал сам контекст context : у контейнер теперь есть контекст
        if context.hasChanges { // если есть изменения в контексте то:
            do {
                try context.save() // перезапись в базу контекста (если были изменения - context.hasChanges)
            } catch {
                _ = error as NSError  // а если не получилось - то ошибку выдадим
                fatalError(" \(error.localizedDescription) ?? ошибка сохранения данных из контекста в базу данных")
            }
        }
    }
    
        
   
    //MARK: получить данные заметок________________________________________________________________________________
    func fetchAllNotes(){
        let req = Note.fetchRequest() // получил данные
        //если есть заметки - try? - блок псле трай может выдать ошибку - это есть {обрабтка ошибки}
        if let notes = try? persistentContainer.viewContext.fetch(req) {
            self.notes = notes
        }
    }
    
    //MARK: записать данные заметок
    func addNewNote(title: String, text: String) {
        let note = Note(context: persistentContainer.viewContext)
        note.id = UUID().uuidString
        note.title = title
        note.text = text
        note.data = Date()
        
        saveContext()
        fetchAllNotes()
    }


    
    
    
    
    //MARK: получить данные постов________________________________________________________________________________
    func fetchAllPosts(){
        let req = MainTapeCell.fetchRequest() // получил данные
        //если есть заметки - try? - блок псле трай может выдать ошибку - это есть {обрабтка ошибки}
        do {
               let main = try persistentContainer.viewContext.fetch(req)
               self.mainCell = main
           } catch {
               print("Ошибка: \(error)")
           }

    }
    

    //MARK: записать данные posts
    func addNewTextPost(newlabelOnTopHeadLeftData: String,
                        newtopTextFieldHeaderCenter: String,
                       newtopTextFieldHeaderRight: String,      //
                        newtexFildDescription: String,
                        newshortLongTexFild: String,
                        newriskProc: String,
                        newpotentialProc: String,
                        newriskOfProfitText: String,
                        newpriceEnterText: String,
                        newarmValue: String,
                        newstopLossValue: String,
                        newstopProfitValue: String,
                        newtextViewEnter: String,
                        newtextViewOut: String,
                        newvolumeEnterValue: String,
                        newcomissionValue: String,
                        newpossibleRezaltValue: String,
                        newpossibleRezaltProcent: String,
                        newpossibleLossValue: String,
                        newpossibleLossProcent: String,
                        newfactualRezaltValue: String,
                        newfactualRezaltProcent: String,
                        newsetStopButton: String,
                        newsetProfitButton: String,
                        newtextMistake: String,
                        newdrawUpProfit: String,
                        newdrawDownRisk: String,
                        newallMistakes: String,
                        newMyDate: String
    
    
    
    ) {
        let main = MainTapeCell(context: persistentContainer.viewContext)
        
        main.data = Date()
        main.id = UUID().uuidString
        main.labelOnTopHeadLeftData = newlabelOnTopHeadLeftData
        main.topTextFieldHeaderCenter = newtopTextFieldHeaderCenter
        main.topTextFieldHeaderRight = newtopTextFieldHeaderRight          //
        main.texFildDescription = newtexFildDescription
        main.shortLongTexFild = newshortLongTexFild
        main.riskProc = newriskProc
        main.potentialProc = newpotentialProc
        main.riskOfProfitText = newriskOfProfitText
        main.priceEnterText = newpriceEnterText
        main.armValue = newarmValue
        main.stopLossValue = newstopLossValue
        main.stopProfitValue = newstopProfitValue
        main.textViewEnter = newtextViewEnter
        main.textViewOut = newtextViewOut
        main.volumeEnterValue = newvolumeEnterValue
        main.comissionValue = newcomissionValue
        main.possibleRezaltValue = newpossibleRezaltValue
        main.possibleRezaltProcent = newpossibleRezaltProcent
        main.possibleLossValue = newpossibleLossValue
        main.possibleLossProcent = newpossibleLossProcent
        main.factualRezaltValue = newfactualRezaltValue
        main.factualRezaltProcent = newfactualRezaltProcent
        main.setStopButton = newsetStopButton
        main.setProfitButton = newsetProfitButton
        main.textMistake = newtextMistake
        main.drawDownRisk = newdrawDownRisk
        main.drawUpProfit = newdrawUpProfit
        main.allMistakes = newallMistakes
        main.myDate = newMyDate
      
        
        saveContext()
        fetchAllPosts()
    }

    


    
    
    
    
    //MARK: записать данные posts
    func addNewPhoto(newPhoto: [Data]

    ) {
        let main = MainTapeCell(context: persistentContainer.viewContext)
        
        main.data = Date()
        main.id = UUID().uuidString
        main.photo = newPhoto
        
        saveContext()
        fetchAllPosts()
    }

    
}












































/*
 
 //MARK: сохраняю в память
 //это обьект в базе данных который хранить будет фото
 //PhotoInScrolCell - создано в классе  PhotoInScrolCell+CoreDataProperties
 public func createdPhotoInScrolCell(id: Int16, title: String) {
 guard let photoEntityDescription = NSEntityDescription.entity(forEntityName: "PhotoInScrolCell", in: context) else {
 return print("ошибка в CoreDataManager - func createdPhoto")}
 let photoInScrolCell = PhotoInScrolCell(entity: photoEntityDescription, insertInto: context)
 photoInScrolCell.id = id
 photoInScrolCell.title = title
 
 appDelegate.saveContext()
 }
 
 
 //MARK: достаю из памяти ВСЕ обьеьы типа photoInScrolCell
 public func fetchPhotoInScrolCell() -> [PhotoInScrolCell] {
 let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "PhotoInScrolCell")//  это запрос к базе данных для получения всех обьектов типа "PhotoInScrolCell"
 do {
 return try context.fetch(fetchRequest) as! [PhotoInScrolCell] // привожу все к массиву с обьектами и возвращаю его
 } catch {
 print("ошибка при получении PhotoInScrolCell из базы данных ", error.localizedDescription)
 }
 return []
 }
 
 
 //MARK: достаю из памяти ОДИН ОБЬЕКТ (сперва все обьеьы типа photoInScrolCell  и затем ищу конкретный обьект)
 public func fetchPhotoInScrolCell(id: Int16) -> PhotoInScrolCell? {
 let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "PhotoInScrolCell")//  это запрос к базе данных для получения всех обьектов типа "PhotoInScrolCell"
 do {
 guard let photos = try? context.fetch(fetchRequest) as? [PhotoInScrolCell] else { return nil } // обратился ко всем фото и привел их к массиву их этих фото и теперь ниже мне доступен эттом все массив и его элемменты
 return photos.first(where: { $0.id == id})// возвращаю конкретное фото
 }
 }
 
 //MARK: обновить обьект (данные) в базе = ПЕРЕЗАПИСАТЬ
 public func updatePhotoInScrolCell(id: Int16, newTitle: String) {
 let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "PhotoInScrolCell")//  это запрос к базе данных для получения всех обьектов типа "PhotoInScrolCell"
 // ищу нужное фото
 do {
 guard let photos = try? context.fetch(fetchRequest) as? [PhotoInScrolCell],  // обратился ко всем фото и привел их к массиву их этих фото и теперь ниже мне доступен эттом                                                                             все массив и его элемменты = извлек обьект из контекста
 let photo = photos.first(where: { $0.id == id}) else { return }// возвращаю конкретное фото
 photo.title = newTitle   // манипуляции с обьектом - дале нужно будет сохранить в контекст
 photo.id = id
 }
 appDelegate.saveContext() // сохранил измененные данные в контекст
 }
 
 
 //MARK: удалить все обьекты из базы
 public func deleteAllObject() {
 let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "PhotoInScrolCell")//  это запрос к базе данных для получения всех обьектов типа "PhotoInScrolCell"
 
 do {
 let photos = try? context.fetch(fetchRequest) as? [PhotoInScrolCell] // привел все в массив фото
 photos?.forEach{ context.delete($0) } // прошел по всему массиву фото и удалил каждый обьект и массива
 }
 appDelegate.saveContext() // сохранил изменный - уже пустой массив в контекст
 }
 
 
 //MARK: удалить ОДИН ОБЬЕКТ из базы
 public func deleteOneObject(id: Int16) {
 let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "PhotoInScrolCell")//  это запрос к базе данных для получения всех обьектов типа "PhotoInScrolCell"
 // fetchRequest.predicate = NSPredicate(format: "id == %%", id)
 do {
 guard let photos = try? context.fetch(fetchRequest) as? [PhotoInScrolCell], // привел все в массив фото
 let photo = photos.first(where: { $0.id == id } ) else { return } // если получили фото
 context.delete(photo)    // то удаляю этот обьект
 }
 appDelegate.saveContext() // сохранил измения
 }
 
 
 //MARK: fetchRequest
 // fetchRequest.predicate = NSPredicate(format: "id == %%", id) // метод для поиска в базе по конкретному аргументу - тут например поиск по id и  fetchRequest теперь хранит значение не всех обьектов этого типа  - а конкретного по id
 // также можно с помощью джинеиков именить эти функции чтобымогли обрабатывать разные типы
 
 */










//MARK: 0101010101010101010101010101010101010110100101    _     ГРАНИЦА     _     010101100101010101010101010101010101010101010101010101010101


// ниже норма резерв

/*
// норм данные работает сохранение данных заметок

import Foundation
import UIKit
import CoreData

// MARK: CRUD - CREATED READ UPDATE DELETE
class CoreDataManager: NSObject {
    
    var notes = [Note]() // создал экземпляр сущности которая хранит заметки
    
    var mainCell = [MainCellData]()  // создал экземпляр сущности которая хранит днные ячейки
    
    static let shared = CoreDataManager() // сингл тон чтобы контексты не смешивались
    // через  CoreDataManager.shared - получаю доступ к свойствам и методам, то есть сразу здесь проинициализировал
    
    
    private override init() {
        super.init()
        DispatchQueue.main.async {
            self.fetchAllNotes()
        }
    }
        
    //MARK: стандартные данные 1 = получил доступ (”создал”) к контейнеру
    // ниже ссылка на контейне и именем "CoreData" - это в самой памяти телефона - с ним медленное взаимодействие
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "CoreDataModel") //-    контейнер (база””)  в памятителефона с именем CoreDataModel
        container.loadPersistentStores ( completionHandler:  { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError(" ошибка полученния данных самого контейнера  \(error), \(error.userInfo)")
            }
        })
        return container // представляет хранилище даных в самой памяти телефона
    }()
    
    //MARK: стандартные данные 2 = получил доступ (”создал”) контекст
    // ниже контекст - это копия данных из памяти - но находится в оперативной памяти и пзволяет оперативно взаимодействовать (слепок базы данных)
    //функция сохраняющая данные из контекста в саму базу данных
    func saveContext() {
        let context = persistentContainer.viewContext  // создал сам контекст context : у контейнер теперь есть контекст
        if context.hasChanges { // если есть изменения в контексте то:
            do {
                try context.save() // перезапись в базу контекста (если были изменения - context.hasChanges)
            } catch {
                _ = error as NSError  // а если не получилось - то ошибку выдадим
                fatalError(" \(error.localizedDescription) ?? ошибка сохранения данных из контекста в базу данных")
            }
        }
    }
    
    
    
    
    //MARK: получить данные заметок
    func fetchAllNotes(){
        let req = Note.fetchRequest() // получил данные
        //если есть заметки - try? - блок псле трай может выдать ошибку - это есть {обрабтка ошибки}
        if let notes = try? persistentContainer.viewContext.fetch(req) {
            self.notes = notes
        }
    }
    
    //MARK: записать данные заметок
    func addNewNote(title: String, text: String) {
        let note = Note(context: persistentContainer.viewContext)
        note.id = UUID().uuidString
        note.title = title
        note.text = text
        note.data = Date()
        
        saveContext()
        fetchAllNotes()
    }
    
    
    
    //MARK: получить данные для ячейки
    func fetchAllCellMain(){
        let req = MainCellData.fetchRequest() // получил данные
        //если есть заметки try? - блок псле трай может выдать ошибку {обрабтка ошибки}
        if let mainCell = try? persistentContainer.viewContext.fetch(req) {
            self.mainCell = mainCell
        }
    }
    
    //MARK: записать ВСЕ данные ячейки
    func addNewCellMain(descriptionOut: String,
                        descriptionEnter: String,
                        priseOut: Double,
                        priseEnter: Double,
                        potential: Double,
                        risc: Double,
                        numberTrade: Double,
                        dataTop: Double,
                        nameTradeTop: String,
                        images: Data?,
                        descriptionTOP: String,
                        descriptionShortLong: String,
                        descriptionMistake: String,
                        pickerProfit: String,
                        pickerStop: String,
                        factualResultProcent: Double,
                        factualRezaltMoney: Double,
                        arm: Double,
                        volumeEnter: Double ) {

        let cell = MainCellData(context: persistentContainer.viewContext)
        
        cell.idCell = UUID().uuidString
        cell.descriptionEnter = descriptionEnter
        cell.priseOut = priseOut
        cell.priseEnter = priseEnter
        cell.descriptionOut = descriptionOut
        cell.potential = potential
        cell.risc = risc
        cell.numberTrade = numberTrade
        cell.dataTop = dataTop
        cell.nameTradeTop = nameTradeTop
        cell.images = images
        cell.descriptionTOP = descriptionTOP
        cell.descriptionShortLong = descriptionShortLong
        cell.descriptionMistake = descriptionMistake
        cell.pickerProfit = pickerProfit
        cell.pickerStop = pickerStop
        cell.factualResultProcent = factualResultProcent
        cell.factualRezaltMoney = factualRezaltMoney
        cell.arm = arm
        cell.volumeEnter = volumeEnter
        
        saveContext()
        fetchAllCellMain()
    }

    
}
*/
