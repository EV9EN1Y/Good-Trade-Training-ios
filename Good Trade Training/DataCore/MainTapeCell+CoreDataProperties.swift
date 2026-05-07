//
//  MainTapeCell+CoreDataProperties.swift
//  Good Trade Training
//
//  Created by Евгений Черников on 16.11.2024.
//
//

import Foundation
import CoreData


extension MainTapeCell {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<MainTapeCell> {
        return NSFetchRequest<MainTapeCell>(entityName: "MainTapeCell")
    }

    
    @NSManaged public var labelOnTopHeadLeftData: String?
    @NSManaged public var id: String?
    @NSManaged public var data: Date?
    @NSManaged public var text1: String?
    @NSManaged public var topTextFieldHeaderCenter: String?
    @NSManaged public var topTextFieldHeaderRight: String?
    @NSManaged public var texFildDescription: String?
    @NSManaged public var shortLongTexFild: String?
    @NSManaged public var riskProc: String?
    @NSManaged public var potentialProc: String?
    @NSManaged public var riskOfProfitText: String?
    @NSManaged public var priceEnterText: String?
    @NSManaged public var armValue: String?
    @NSManaged public var stopLossValue: String?
    @NSManaged public var stopProfitValue: String?
    @NSManaged public var textViewEnter: String?
    @NSManaged public var textViewOut: String?
    @NSManaged public var volumeEnterValue: String?
    @NSManaged public var comissionValue: String?
    @NSManaged public var possibleRezaltValue: String?
    @NSManaged public var possibleRezaltProcent: String?
    @NSManaged public var possibleLossValue: String?
    @NSManaged public var possibleLossProcent: String?
    @NSManaged public var factualRezaltValue: String?
    @NSManaged public var factualRezaltProcent: String?
    @NSManaged public var setStopButton: String?
    @NSManaged public var setProfitButton: String?
    @NSManaged public var textMistake: String?
    @NSManaged public var photo: [Data]?
    
    @NSManaged public var drawDownRisk: String?
    @NSManaged public var drawUpProfit: String?
    @NSManaged public var allMistakes: String?
    
    @NSManaged public var myDate: String?
    


}





extension MainTapeCell : Identifiable {
    
    //обновление перезапись данных
    func updateMainCell(uolabelOnTopHeadLeftData: String,
                        upnewtopTextFieldHeaderCenter: String,
                        uptopTextFieldHeaderRight: String,     //
                        uptexFildDescription: String,
                        upshortLongTexFild: String,
                        upriskProc: String,
                        uppotentialProc: String,
                        upriskOfProfitText: String,
                        uppriceEnterText: String,
                        uparmValue: String,
                        upstopLossValue: String,
                        upstopProfitValue: String,
                        uptextViewEnter: String,
                        uptextViewOut: String,
                        upvolumeEnterValue: String,
                        upcomissionValue: String,
                        uppossibleRezaltValue: String,
                        uppossibleRezaltProcent: String,
                        uppossibleLossValue: String,
                        uppossibleLossProcent: String,
                        upfactualRezaltValue: String,
                        upfactualRezaltProcent: String,
                        upsetStopButton: String,
                        upsetProfitButton: String,
                        uptextMistake: String,
                        updrawDownRisk: String,
                        updrawUpProfit: String,
                        upallMistakes: String
               
                 //       upmyDate: String
                        
                        
    ){
        self.data = Date()
        self.labelOnTopHeadLeftData = uolabelOnTopHeadLeftData
        self.topTextFieldHeaderCenter = upnewtopTextFieldHeaderCenter
       self.topTextFieldHeaderRight = uptopTextFieldHeaderRight          //
        self.texFildDescription = uptexFildDescription
        self.shortLongTexFild = upshortLongTexFild 
        self.riskProc = upriskProc
        self.potentialProc = uppotentialProc
        self.riskOfProfitText = upriskOfProfitText
        self.priceEnterText = uppriceEnterText
        self.armValue = uparmValue
        self.stopLossValue = upstopLossValue
        self.stopProfitValue = upstopProfitValue
        self.textViewEnter = uptextViewEnter
        self.textViewOut = uptextViewOut
        self.volumeEnterValue = upvolumeEnterValue
        self.comissionValue = upcomissionValue
        self.possibleRezaltValue = uppossibleRezaltValue
        self.possibleRezaltProcent = uppossibleRezaltProcent
        self.possibleLossValue = uppossibleLossValue
        self.possibleLossProcent = uppossibleLossProcent
        self.factualRezaltValue = upfactualRezaltValue
        self.factualRezaltProcent = upfactualRezaltProcent
        self.setStopButton = upsetStopButton
        self.setProfitButton = upsetProfitButton
        self.textMistake = uptextMistake
        self.drawUpProfit = updrawUpProfit
        self.drawDownRisk = updrawDownRisk
        self.allMistakes = upallMistakes
     
     //   self.myDate = upmyDate
        
        try? managedObjectContext?.save()
    }
    
    
 
    
    
    //обновление фоток
    func updateMainCellPhoto(upPhoto: [Data]
    ){
        self.data = Date()
        self.photo = upPhoto
        try? managedObjectContext?.save()
    }
    


    //удаление данных всего обьекта сразу
    func deleteMainCell(){
        managedObjectContext?.delete(self) // удалили обьект из контекста
        try? managedObjectContext?.save()  // сохранили контект в базу данных
    }
    
    
    
    
    
    
    
}
