
import Foundation
import CoreData
import UIKit
import OSLog

class SQLiteSqlQuery{
    
    private var apiResource:ApiResource<Any>?
    private let logger = Logger(subsystem: Constants.getAppName()!, category: ClassName.getSQLiteSqlQuery()!)
    static let shareInstance = SQLiteSqlQuery()
    let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    func savePlots(object:PlotResponseData)throws{
        let entityName = NSEntityDescription.insertNewObject(forEntityName: "Plot", into: context) as! Plot
        entityName.id = Int64(object.id!)
        entityName.projectId = object.projectId
        entityName.landscapeUnit = object.landscapeUnit
        entityName.polygonId = Int64(object.objectId!)
        entityName.externalPlotId = Int64(object.externalPlotId!)
        entityName.objectId = Int64(object.objectId!)
        entityName.externalCsuId = Int64(object.externalCsuId!)
        entityName.customerId = Int64(object.customerId!)
        entityName.projectYear = object.projectYear
        entityName.plotNo = Int64(object.plotNo!)
        entityName.plotName = object.plotName
        entityName.shape = object.shape
        entityName.status = object.status
        entityName.statusId = Int64(object.statusId!)
        entityName.latitudeDd = Double(object.latitudeDd!)
        entityName.longitudeDd = Double(object.longitudeDd!)
        entityName.insurance = object.insurance
        entityName.ecoType = object.ecoType
        entityName.allowanceRemoval = object.allowanceRemoval
        entityName.fiz = object.fiz
        entityName.gridSize = Int64(object.gridSize!)
        entityName.gridType = object.gridType
        entityName.l1PlotRadius = Int64(object.l1PlotRadius!)
        entityName.l2PlotRadius = Int64(object.l2PlotRadius!)
        entityName.l3PlotRadius = Int64(object.l3PlotRadius!)
        entityName.l4PlotRadius = Int64(object.l4PlotRadius!)
        entityName.plotHeight = Double(object.plotHeight!)
        entityName.siteIndexTreeAge = Int64(object.siteIndexTreeAge!)
        entityName.siteIndexTreeNo = Int64(object.siteIndexTreeNo!)
        entityName.elevation = Double(object.elevation!)
        entityName.utmEasting = Double(object.utmEasting!)
        entityName.utmNorthing = Double(object.utmNorthing!)
        entityName.utmZone = Int64(object.utmZone!)
        entityName.albersEasting = Double(object.albersEasting!)
        entityName.albersNorthing = Double(object.albersNorthing!)
        entityName.photo1 = object.photo1
        entityName.photo2 = object.photo2
        entityName.plotSource = Int64(object.plotSource!)
        entityName.contractor = Int64(object.contractor!)
        entityName.surveyor = Int64(object.surveyor!)
        entityName.otherSurveyor = object.otherSurveyor
        entityName.surveyDate = object.surveyDate
        entityName.relocated = Int64(object.relocated!)
        entityName.newLatitude = Double(object.newLatitude!)
        entityName.newLongitude = Double(object.newLongitude!)
        entityName.treeCount = Double(object.treeCount!)
        entityName.lidarTargetPlot = Int64(object.lidarTargetPlot!)
        entityName.gcpName = Int64(object.gcpName!)
        entityName.targetHeight = Double(object.targetHeight!)
        entityName.height = Double(object.height!)
        entityName.targetLatitude = Double(object.targetLatitude!)
        entityName.targetLongitude = Double(object.targetLongitude!)
        entityName.targetElevation = Double(object.targetElevation!)
        entityName.version = Double(object.version!)
        entityName.samplingDate = object.samplingDate
        entityName.isActive = object.isActive!
        entityName.createdAt = object.createdAt
        entityName.updatedAt = object.updatedAt
        entityName.deletedAt = object.deletedAt
        entityName.otherContractor = object.otherContractor
        entityName.isSavedPlot = false
        entityName.isSynced = false
        do{
            try context.save()
        }catch ResultType.error(let errorString) {
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            throw ResultType.error(errorString)
        }
    }
    func updatePlots(object:PlotResponseData)throws{
           
           let entity = NSEntityDescription.entity(forEntityName: "Plot", in: context)
              let request = NSFetchRequest<NSFetchRequestResult>()
              request.entity = entity
           let ID = object.id
              let predicate = NSPredicate(format: "(id = %i)", ID!)
              request.predicate = predicate
              do {
                  let results =
                      try context.fetch(request)
                  let objectUpdate = results[0] as! NSManagedObject
                  
                  //for update data
                  
                  objectUpdate.setValue(object.plotSource, forKey: "plotSource")
                  objectUpdate.setValue(object.relocated, forKey: "relocated")
                  objectUpdate.setValue(object.contractor, forKey: "contractor")
                  objectUpdate.setValue(object.otherContractor, forKey: "otherContractor")
                  objectUpdate.setValue(object.surveyor, forKey: "surveyor")
                  objectUpdate.setValue(object.otherSurveyor, forKey: "otherSurveyor")
                  objectUpdate.setValue(object.surveyDate, forKey: "surveyDate")
                  
                  objectUpdate.setValue(object.l1PlotRadius, forKey: "l1PlotRadius")
                  objectUpdate.setValue(object.l2PlotRadius, forKey: "l2PlotRadius")
                  objectUpdate.setValue(object.l3PlotRadius, forKey: "l3PlotRadius")
                  objectUpdate.setValue(object.l4PlotRadius, forKey: "l4PlotRadius")
                  
                  objectUpdate.setValue(object.lidarTargetPlot, forKey: "lidarTargetPlot")
                  objectUpdate.setValue(object.gcpName, forKey: "gcpName")
                  objectUpdate.setValue(object.targetHeight, forKey: "targetHeight")
                  objectUpdate.setValue(object.targetElevation, forKey: "targetElevation")
                  objectUpdate.setValue(object.targetLatitude, forKey: "targetLatitude")
                  objectUpdate.setValue(object.targetLongitude, forKey: "targetLongitude")
                  objectUpdate.setValue(true, forKey: "isSavedPlot")
                  objectUpdate.setValue(object.isSynced, forKey: "isSynced")
                  
                 
                  
                  try context.save()
                  NotificationCenter.default.post(name: Notification.Name(API.updateplots), object: nil)
              }catch ResultType.error(let errorString) {
                  let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
                  logger.log ("\(errorMessage.debugDescription)")
                  throw ResultType.error(errorString)
              }
       }
    func updatePlotsSyncInfo(object:PlotResponseData)throws{
           
           let entity = NSEntityDescription.entity(forEntityName: "Plot", in: context)
              let request = NSFetchRequest<NSFetchRequestResult>()
              request.entity = entity
           let ID = object.id
              let predicate = NSPredicate(format: "(id = %i)", ID!)
              request.predicate = predicate
              do {
                  let results = try context.fetch(request)
                  if results.count>0 {
                      let objectUpdate = results[0] as! NSManagedObject
                      objectUpdate.setValue(object.isSynced, forKey: "isSynced")
                      try context.save()
                  }
                  NotificationCenter.default.post(name: Notification.Name(API.updateplotsSyncInfo), object: nil)
              }catch ResultType.error(let errorString) {
                  let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
                  logger.log ("\(errorMessage.debugDescription)")
                  throw ResultType.error(errorString)
              }

       }
    func getAllPlots()throws -> [Plot]{
        var plot:[Plot] = []
        
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Plot")
        do{
            plot = try context.fetch(fetchRequest) as! [Plot]
            debugPrint(plot)
        }catch ResultType.error(let errorString){
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            throw ResultType.error(errorString)
        }
        
        return plot
    }

    
    func save(object:TreeViewModelRequest)throws{
        var primaryKey = Int64()
        let arrPlotList = try SQLiteSqlQuery.shareInstance.getAllData()
        if arrPlotList.count > 0 {
            let entityCount = (arrPlotList.count - 1)
            let lastRecord = arrPlotList[entityCount]
            let key = lastRecord.id + 1
            primaryKey = key
            debugPrint(primaryKey)
        }else{
            primaryKey = Constants.getIntialPrimaryKey()!
        }
        
//        do{
//            let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Tree")
//            fetchRequest.predicate = NSPredicate(format: "externalTreeId == %i", object.externalTreeId!)
//            let numberOfRecords = try context.count(for: fetchRequest)
//            if numberOfRecords == 0 {
//                debugPrint(numberOfRecords)
//            }else{
//                debugPrint(numberOfRecords)
//                throw ResultType.error(ServiceMessage.getExternalTreeIdNotBeingSameMessage())
//            }
//        }catch ResultType.error(let errorString) {
//            throw ResultType.error(errorString)
//        }
        
        let entityName = NSEntityDescription.insertNewObject(forEntityName: "Tree", into: context) as! Tree
        entityName.id = primaryKey
        entityName.plotId = object.plotId!
        entityName.externalTreeId = object.externalTreeId!
        entityName.objectId = object.objectId!
        entityName.externalCsuId = object.externalCsuId!
        entityName.customerId = object.customerId!
        entityName.annualCarbonSeq = object.annualCarbonSeq!
        entityName.barkBiomass = object.barkBiomass!
        entityName.branchBiomass = object.branchBiomass!
        entityName.deadTimberVolume = object.deadTimberVolume!
        entityName.ecoType = object.ecoType!
        entityName.foliageBiomass = object.foliageBiomass!
        entityName.lifeTimeCarbonSeq = object.lifeTimeCarbonSeq!
        entityName.liveTimberVolume = object.liveTimberVolume!
        entityName.totalBiomass = object.totalBiomass!
        entityName.treeHeight = object.treeHeight!
        entityName.wholeStemBiomass = object.wholeStemBiomass!
        entityName.ageCorrected = object.ageCorrected!
        entityName.ageCounted = object.ageCounted!
        entityName.carbonSequestration = object.carbonSequestration!
        entityName.carbonSequestrationRate = object.carbonSequestrationRate!
        entityName.cwdBottomDiameter = object.cwdBottomDiameter!
        entityName.cwdTopDiameter = object.cwdTopDiameter!
        entityName.diameterDbh = object.diameterDbh!
        //entityName.latitude = object.latitude!
       // entityName.longitude = object.longitude!
        
       // entityName.carbonethic = object.carbonethic
        entityName.shape = object.shape
        entityName.species = object.species!
        entityName.age = object.age ?? 0
       // entityName.columnClass = object.columnClass
        entityName.layer = object.layer!
        entityName.length = object.length
        entityName.notes = object.notes
        entityName.version = object.version ?? 0
        entityName.samplingDate = object.samplingDate
        entityName.isActive = object.isActive ?? false
        entityName.createdAt = object.createdAt
        entityName.updatedAt = object.updatedAt
        entityName.deletedAt = object.deletedAt
        entityName.lastSyncAt = object.lastSyncAt
        entityName.isSynced = object.isSynced ?? false
        entityName.allowanceRemoval = object.allowanceRemoval
        entityName.confirmClass = object.confirmClass ?? 0
        entityName.diameter = object.diameter ?? 0
        entityName.hardwoodClass = object.hardwoodClass ?? 0
        entityName.insurance = object.insurance
        entityName.name = object.name
        entityName.siteIndex = object.siteIndex ?? 0
        entityName.status = object.status
        entityName.treeLocationLatitude = object.treeLocationLatitude ?? 0
        entityName.treeLocationLongitude = object.treeLocationLongitude ?? 0
        entityName.treeX = object.treeX ?? 0
        entityName.treeY = object.treeY ?? 0
        entityName.treeZ = object.treeZ ?? 0
        
        //allowanceRemoval String?
        //confirmClass int64?
        //diameter Double?
        //hardwoodClass Int64?
        //insurance String?
        //name  String?
        //siteIndex Int64?
        //status String?
        //treeLocationLatitude Double?
        //treeLocationLongitude Double?
        //treeX Double?
        //treeY Double?
        //treeZ Double?
    
//        let arrImages  = convertDataToImages(imageDataArray: object.treeImages!)
//        createFolderInDocumentDirectory(arrImages: arrImages, id: primaryKey)
//
//        if let arrVideo = object.treeVideo {
//            if arrVideo.count > 0{
//                createVideoFolderInDocumentDirectory(arrVideo: arrVideo, id: primaryKey)
//            }
//        }
        do{
            try context.save()
        }catch ResultType.error(let errorString) {
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            throw ResultType.error(errorString)
        }
    }
    
    func getAllData()throws -> [Tree]{
        var tree:[Tree] = []
        
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Tree")
        do{
            tree = try context.fetch(fetchRequest) as! [Tree]
            debugPrint(tree)
        }catch ResultType.error(let errorString){
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            throw ResultType.error(errorString)
        }
        
        return tree
    }
    
    func getAllDataForTreeList(plotId:Int64)throws -> [Tree]{
        var tree:[Tree] = []
        
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Tree")
        fetchRequest.predicate = NSPredicate(format: "plotId == %i", plotId) //plotId
        do{
            tree = try context.fetch(fetchRequest) as! [Tree]
            debugPrint(tree)
        }catch ResultType.error(let errorString){
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            throw ResultType.error(errorString)
        }
        return tree
    }
    
    func getAllTreeForPost(plotId:Int64)throws -> [Tree]{
        var tree:[Tree] = []
        
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Tree")
        fetchRequest.predicate = NSPredicate(format: "plotId == %i", plotId) //plotId
        do{
            tree = try context.fetch(fetchRequest) as! [Tree]
            debugPrint(tree)
        }catch ResultType.error(let errorString){
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            throw ResultType.error(errorString)
        }
        return tree
    }
    
    func Update(object:TreeViewModelRequest)throws {
        let entity = NSEntityDescription.entity(forEntityName: "Tree", in: context)
           let request = NSFetchRequest<NSFetchRequestResult>()
           request.entity = entity
        let ID = object.id
           let predicate = NSPredicate(format: "(id = %i)", ID!)
           request.predicate = predicate
           do {
               let results =
                   try context.fetch(request)
               let objectUpdate = results[0] as! NSManagedObject
            //   objectUpdate.setValue(object.plotId, forKey: SQLiteTableStructure.getPlotId()!)
            //   objectUpdate.setValue(object.externalTreeId, forKey: SQLiteTableStructure.getExternalTreeId()!)
              // objectUpdate.setValue(object.objectId, forKey: SQLiteTableStructure.getObjectId()!)
               objectUpdate.setValue(object.externalCsuId, forKey: SQLiteTableStructure.getExternalCsuId()!)
               objectUpdate.setValue(object.customerId, forKey: SQLiteTableStructure.getCustomerId()!)
               objectUpdate.setValue(object.annualCarbonSeq, forKey: SQLiteTableStructure.getAnnualCarbonSeq()!)
               objectUpdate.setValue(object.barkBiomass, forKey: SQLiteTableStructure.getBarkBiomass()!)
               objectUpdate.setValue(object.branchBiomass, forKey: SQLiteTableStructure.getBranchBiomass()!)
               objectUpdate.setValue(object.deadTimberVolume, forKey: SQLiteTableStructure.getDeadTimberVolume()!)
               objectUpdate.setValue(object.ecoType, forKey: SQLiteTableStructure.getEcoType()!)
               objectUpdate.setValue(object.foliageBiomass, forKey: SQLiteTableStructure.getFoliageBiomass()!)
               objectUpdate.setValue(object.lifeTimeCarbonSeq, forKey: SQLiteTableStructure.getLifeTimeCarbonSeq()!)
               objectUpdate.setValue(object.liveTimberVolume, forKey: SQLiteTableStructure.getLiveTimberVolume()!)
               objectUpdate.setValue(object.totalBiomass, forKey: SQLiteTableStructure.getTotalBiomass()!)
               objectUpdate.setValue(object.treeHeight, forKey: SQLiteTableStructure.getTreeHeight()!)
               objectUpdate.setValue(object.wholeStemBiomass, forKey: SQLiteTableStructure.getWholeStemBiomass()!)
               objectUpdate.setValue(object.ageCorrected, forKey: SQLiteTableStructure.getAgeCorrected()!)
               objectUpdate.setValue(object.ageCounted, forKey: SQLiteTableStructure.getAgeCounted()!)
               objectUpdate.setValue(object.carbonSequestration, forKey: SQLiteTableStructure.getCarbonSequestration()!)
               objectUpdate.setValue(object.carbonSequestrationRate, forKey: SQLiteTableStructure.getCarbonSequestrationRate()!)
               objectUpdate.setValue(object.cwdBottomDiameter, forKey: SQLiteTableStructure.getCwdBottomDiameter()!)
               objectUpdate.setValue(object.cwdTopDiameter, forKey: SQLiteTableStructure.getCwdTopDiameter()!)
               objectUpdate.setValue(object.diameterDbh, forKey: SQLiteTableStructure.getDiameterDbh()!)
               objectUpdate.setValue(object.shape, forKey: SQLiteTableStructure.getColumnShape()!)
               objectUpdate.setValue(object.species, forKey: SQLiteTableStructure.getColumnSpecies()!)
               objectUpdate.setValue(object.age, forKey: SQLiteTableStructure.getColumnAge()!)
               objectUpdate.setValue(object.layer, forKey: SQLiteTableStructure.getColumnLayer()!)
               objectUpdate.setValue(object.length, forKey: SQLiteTableStructure.getColumnLength()!)
               objectUpdate.setValue(object.notes, forKey: SQLiteTableStructure.getColumnNotes()!)
               objectUpdate.setValue(object.version, forKey: SQLiteTableStructure.getColumnVersion()!)
               objectUpdate.setValue(object.samplingDate, forKey: SQLiteTableStructure.getColumnSamplingDate()!)
               objectUpdate.setValue(object.isActive, forKey: SQLiteTableStructure.getColumnIsActive()!)
               objectUpdate.setValue(object.createdAt, forKey: SQLiteTableStructure.getColumnCreatedAt()!)
               objectUpdate.setValue(object.updatedAt, forKey: SQLiteTableStructure.getColumnUpdatedAt()!)
               objectUpdate.setValue(object.deletedAt, forKey: SQLiteTableStructure.getColumnDeletedAt()!)
               objectUpdate.setValue(object.lastSyncAt, forKey: SQLiteTableStructure.getColumnLastSyncAt()!)
               objectUpdate.setValue(object.isSynced, forKey: SQLiteTableStructure.getColumnIsSynced()!)
               objectUpdate.setValue(object.allowanceRemoval, forKey: SQLiteTableStructure.getColumnAllowanceRemoval()!)
               objectUpdate.setValue(object.confirmClass, forKey: SQLiteTableStructure.getColumnConfirmClass()!)
               objectUpdate.setValue(object.diameter, forKey: SQLiteTableStructure.getColumnDiameter()!)
               objectUpdate.setValue(object.hardwoodClass, forKey: SQLiteTableStructure.getColumnHardwoodClass()!)
               objectUpdate.setValue(object.insurance, forKey: SQLiteTableStructure.getColumnInsurance()!)
               objectUpdate.setValue(object.name, forKey: SQLiteTableStructure.getColumnName()!)
               objectUpdate.setValue(object.siteIndex, forKey: SQLiteTableStructure.getColumnSiteIndex()!)
               objectUpdate.setValue(object.status, forKey: SQLiteTableStructure.getColumnStatus()!)
               objectUpdate.setValue(object.treeLocationLatitude, forKey: SQLiteTableStructure.getColumnTreeLocationLatitude()!)
               objectUpdate.setValue(object.treeLocationLongitude, forKey: SQLiteTableStructure.getColumnTreeLocationLongitude()!)
               objectUpdate.setValue(object.treeX, forKey: SQLiteTableStructure.getColumnTreeX()!)
               objectUpdate.setValue(object.treeY, forKey: SQLiteTableStructure.getColumnTreeY()!)
               objectUpdate.setValue(object.treeZ, forKey: SQLiteTableStructure.getColumnTreeZ()!)

               //allowanceRemoval String?
               //confirmClass int64?
               //diameter Double?
               //hardwoodClass Int64?
               //insurance String?
               //name  String?
               //siteIndex Int64?
               //status String?
               //treeLocationLatitude Double?
               //treeLocationLongitude Double?
               //treeX Double?
               //treeY Double?
               //treeZ Double?
               
               
               try context.save()
               
           }catch ResultType.error(let errorString) {
               let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
               logger.log ("\(errorMessage.debugDescription)")
               throw ResultType.error(errorString)
           }
       }
    
    func Delete(object:TreeViewModelRequest)throws {
        let entity = NSEntityDescription.entity(forEntityName: "Tree", in: context)
           let request = NSFetchRequest<NSFetchRequestResult>()
           request.entity = entity
        let ID = object.id
           let predicate = NSPredicate(format: "(id = %i)", ID!)
           request.predicate = predicate
           do {
               let results =
                   try context.fetch(request)
               if results.count > 0 {
                   let objectUpdate = results[0] as! NSManagedObject
                   context.delete(objectUpdate)
                   
                   let isremove = RemoveImagesAndVIdeoFromDocDirectoryBeforeUpdate(folderName: ID!)
                   if isremove == true{
                       let arrImages  = convertDataToImages(imageDataArray: object.treeImages!)
                       createFolderInDocumentDirectory(arrImages: arrImages, id: ID!)
                       if let arrVideo = object.treeVideo {
                           if arrVideo.count > 0{
                               createVideoFolderInDocumentDirectory(arrVideo: arrVideo, id: ID!)
                           }
                       }
                   }
                   try context.save()
               } else {
                   
               }
             
               
           }catch ResultType.error(let errorString) {
               let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
               logger.log ("\(errorMessage.debugDescription)")
               throw ResultType.error(errorString)
           }
       }
    
    func createFolderInDocumentDirectory(arrImages:[UIImage],id:Int64){
        var objCBool:ObjCBool = true
        let mainPath = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0];
        let folderPath = mainPath + "/\(id)/"
        debugPrint("folderPath",folderPath)//For Testing purpose
        let isExist = FileManager.default.fileExists(atPath: folderPath, isDirectory: &objCBool)
        if !isExist {
            do {
                try FileManager.default.createDirectory(atPath: folderPath, withIntermediateDirectories: true, attributes: nil)
            } catch {
                print(error)
            }
        }
        
        for i in 0..<arrImages.count{
            let documentDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
            let imageName = uniqueFileNameWithExtention(fileExtension: AppSetting.getImageType(), uniqueString: "\(id)", index: i)
            let imageUrl = documentDirectory.appendingPathComponent("\(id)/\(imageName)")
            if let data = arrImages[i].jpegData(compressionQuality: 1.0){
                do {
                    try data.write(to: imageUrl)
                } catch {
                    print(error)
                }
            }
        }
    }
    
    func createVideoFolderInDocumentDirectory(arrVideo:[Data],id:Int64){
            var objCBool: ObjCBool = true
            let mainPath = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0];
            var folderPath = mainPath + "/\(id)/"
            debugPrint("folderPath",folderPath)//For Testing purpose
            let isExist = FileManager.default.fileExists(atPath: folderPath, isDirectory: &objCBool)
            if isExist {
                do {
                    folderPath = folderPath + AppSetting.getVideoFolderPathPrefix()
                    try FileManager.default.createDirectory(atPath: folderPath, withIntermediateDirectories: true, attributes: nil)
                } catch {
                    print(error)
                }
            }
            
            let documentDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let imageName = AppSetting.getVideoFileName()+"\(id)"+AppSetting.getVideoType()
        let imageUrl = documentDirectory.appendingPathComponent("\(id)"+AppSetting.getVideoFolderName()+imageName)
                do {
                    try arrVideo[0].write(to: imageUrl)
                } catch {
                    print(error)
                }
        }
    
    func convertDataToImages(imageDataArray: [Data]) -> [UIImage] {
        var myImagesArray = [UIImage]()
        imageDataArray.forEach { (imageData) in
            myImagesArray.append(UIImage(data: imageData)!)
        }
        return myImagesArray
    }
    
    func uniqueFileNameWithExtention(fileExtension: String,uniqueString:String,index:Int) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = Constants.getDateFormateForImageName()!
        let dateString: String = formatter.string(from: Date())
        let uniqueName: String = "\(index)_\(uniqueString)_\(dateString)"
        if fileExtension.count > 0 {
            let fileName: String = "\(uniqueName).\(fileExtension)"
            return fileName
        }
        
        return uniqueName
    }
    
    func RemoveImagesAndVIdeoFromDocDirectoryBeforeUpdate(folderName:Int64) -> Bool{

          let nsDocumentDirectory = FileManager.SearchPathDirectory.documentDirectory
          let nsUserDomainMask    = FileManager.SearchPathDomainMask.userDomainMask
          let paths               = NSSearchPathForDirectoriesInDomains(nsDocumentDirectory, nsUserDomainMask, true)
          if let dirPath          = paths.first
          {
              let folderURL = URL(fileURLWithPath: dirPath).appendingPathComponent("\(folderName)")

              do {
                  try FileManager.default.removeItem(at: folderURL)
                  return true
              } catch let error as NSError {
                  print(error.localizedDescription)
                  return false
              }
          }
          return true
      }
    
    func saveLookupData(object:LookupResponseData)throws{
        
        let entityName = NSEntityDescription.insertNewObject(forEntityName:"Lookup", into: context) as! Lookup
        entityName.id = Int64(object.id!)
        entityName.categoryId = Int64(object.categoryId!)
        entityName.value = object.value!
        entityName.valueType = object.valueType!
        entityName.createdAt = object.createdAt!
        entityName.updatedAt = object.updatedAt!
        entityName.deletedAt = object.deletedAt!
    
        do{
            try context.save()
        }catch ResultType.error(let errorString) {
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            throw ResultType.error(errorString)
        }
    }
    
    func getAllLookUPData()throws -> [Lookup]{
        var lookup:[Lookup] = []
        
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Lookup")
        do{
            lookup = try context.fetch(fetchRequest) as! [Lookup]
            debugPrint(lookup)
        }catch ResultType.error(let errorString){
            let errorMessage = ServiceMessage.getTreeApiCallExceptionMessage(exception: errorString)
            logger.log ("\(errorMessage.debugDescription)")
            throw ResultType.error(errorString)
        }
        
        return lookup
    }
}
