//
//  Note+CoreDataProperties.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 12.11.2024.
//
//

import Foundation
import CoreData


extension Note {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Note> {
        return NSFetchRequest<Note>(entityName: "Note")
    }

    @NSManaged public var text: String?
    @NSManaged public var id: String?
    @NSManaged public var title: String?
    @NSManaged public var data: Date?

}

extension Note : Identifiable {
    //обновление перезапись данных
    func updateNote(newTitle: String, newText: String){
        self.title = newTitle
        self.text = newText
        self.data = Date()
        
        try? managedObjectContext?.save()
    }
    
    //удаление данных
    func deleteNote(){
        managedObjectContext?.delete(self) // удалили обьект из контекста
        try? managedObjectContext?.save()  // сохранили контект в базу данных
    }
    
    
    
}
