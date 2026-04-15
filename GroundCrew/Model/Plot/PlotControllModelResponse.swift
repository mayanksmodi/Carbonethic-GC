import Foundation

class PlotControllModelResponse : Codable {
    
    let data: [PlotResponseData]?
    
    init(data:[PlotResponseData]?) {
        self.data = data
    }
}

class PlotResponseData : Codable{
    var id: Int?
    var projectId, landscapeUnit: String?
    var polygonId, externalPlotId, objectId, externalCsuId: Int?
    var customerId: Int?
    var projectYear: String?
    var plotNo: Int?
    var plotName, shape, status: String?
    var statusId: Int?
    var latitudeDd, longitudeDd: Double?
    var insurance, ecoType, allowanceRemoval, fiz: String?
    var gridSize: Int?
    var gridType: String?
    var l1PlotRadius, l2PlotRadius, l3PlotRadius, l4PlotRadius: Int?
    var plotHeight: Double?
    var siteIndexTreeAge, siteIndexTreeNo:Int?
    var elevation: Double?
    var utmEasting, utmNorthing:Double?
    var utmZone: Int?
    var albersNorthing, albersEasting: Double?
    var photo1, photo2: String?
    var plotSource, contractor, surveyor: Int?
    var otherSurveyor, surveyDate: String?
    var relocated: Int?
    var newLatitude, newLongitude, treeCount, targetHeight, height,targetLatitude, targetLongitude,targetElevation: Double?
    var lidarTargetPlot, gcpName: Int?
    var version: Double?
    var samplingDate: String?
    var isActive: Bool?
    var createdAt, updatedAt, deletedAt: String?
    var isSavedPlot :Bool?
    var isSynced :Bool?
    var otherContractor:String?
    init() {
        
    }
    enum CodingKeys: String, CodingKey {
        case id
        case projectId
        case landscapeUnit
        case polygonId
        case externalPlotId
        case objectId
        case externalCsuId
        case customerId
        case projectYear, plotNo, plotName, shape, status
        case statusId
        case latitudeDd
        case longitudeDd
        case insurance, ecoType, allowanceRemoval, fiz, gridSize, gridType, l1PlotRadius, l2PlotRadius, l3PlotRadius, l4PlotRadius, plotHeight, siteIndexTreeAge, siteIndexTreeNo, elevation, utmEasting, utmNorthing, utmZone, albersEasting, albersNorthing, photo1, photo2, otherSurveyor, surveyDate, newLatitude, newLongitude, treeCount, lidarTargetPlot, gcpName, targetHeight, height, targetLatitude, targetLongitude, targetElevation, version, samplingDate, isActive, createdAt, updatedAt, deletedAt, plotSource, contractor, surveyor, relocated,isSavedPlot,isSynced,otherContractor
    }
    
    func setId(id:Int?)throws{
        do{
            if id != nil {
                self.id = id!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
     func setprojectId(projectId:String?)throws{
        do{
            if projectId != nil {
                self.projectId = projectId!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setotherContractor(otherContractor:String?)throws{
       do{
           if otherContractor != nil {
               self.otherContractor = otherContractor!
           }else{
               throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
           }
       }catch{
           throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
       }
   }
    func setlandscapeUnit(landscapeUnit:String?)throws{
        do{
            if landscapeUnit != nil {
                self.landscapeUnit = landscapeUnit!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setpolygonId(polygonId:Int?)throws{
        do{
            if polygonId != nil {
                self.polygonId = polygonId!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setexternalPlotId(externalPlotId:Int?)throws{
        do{
            if externalPlotId != nil {
                self.externalPlotId = externalPlotId!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setobjectId(objectId:Int?)throws{
        do{
            if objectId != nil {
                self.objectId = objectId!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setexternalCsuId(externalCsuId:Int?)throws{
        do{
            if externalCsuId != nil {
                self.externalCsuId = externalCsuId!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setcustomerId(customerId:Int?)throws{
        do{
            if customerId != nil {
                self.customerId = customerId!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setprojectYear(projectYear:String?)throws{
        do{
            if projectYear != nil {
                self.projectYear = projectYear!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setplotNo(plotNo:Int?)throws{
        do{
            if plotNo != nil {
                self.plotNo = plotNo!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
    func setplotName(plotName:String?)throws{
        do{
            if plotName != nil {
                self.plotName = plotName!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setshape(shape:String?)throws{
        do{
            if shape != nil {
                self.shape = shape!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setstatus(status:String?)throws{
        do{
            if status != nil {
                self.status = status!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setstatusId(statusId:Int?)throws{
        do{
            if statusId != nil {
                self.statusId = statusId!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setlatitudeDd(latitudeDd:Double?)throws{
        do{
            if latitudeDd != nil {
                self.latitudeDd = latitudeDd!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setlongitudeDd(longitudeDd:Double?)throws{
        do{
            if longitudeDd != nil {
                self.longitudeDd = longitudeDd!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setinsurance(insurance:String?)throws{
        do{
            if insurance != nil {
                self.insurance = insurance!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setecoType(ecoType:String?)throws{
        do{
            if ecoType != nil {
                self.ecoType = ecoType!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setallowanceRemoval(allowanceRemoval:String?)throws{
        do{
            if allowanceRemoval != nil {
                self.allowanceRemoval = allowanceRemoval!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setfiz(fiz:String?)throws{
        do{
            if fiz != nil {
                self.fiz = fiz!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setgridSize(gridSize:Int?)throws{
        do{
            if gridSize != nil {
                self.gridSize = gridSize!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setgridType(gridType:String?)throws{
        do{
            if gridType != nil {
                self.gridType = gridType!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
    func setl1PlotRadius(l1PlotRadius:Int?)throws{
        do{
            if l1PlotRadius != nil {
                self.l1PlotRadius = l1PlotRadius!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setl2PlotRadius(l2PlotRadius:Int?)throws{
        do{
            if l2PlotRadius != nil {
                self.l2PlotRadius = l2PlotRadius!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setl3PlotRadius(l3PlotRadius:Int?)throws{
        do{
            if l3PlotRadius != nil {
                self.l3PlotRadius = l3PlotRadius!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setl4PlotRadius(l4PlotRadius:Int?)throws{
        do{
            if l4PlotRadius != nil {
                self.l4PlotRadius = l4PlotRadius!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setplotHeight(plotHeight:Double?)throws{
        do{
            if plotHeight != nil {
                self.plotHeight = plotHeight!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setsiteIndexTreeAge(siteIndexTreeAge:Int?)throws{
        do{
            if siteIndexTreeAge != nil {
                self.siteIndexTreeAge = siteIndexTreeAge!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setsiteIndexTreeNo(siteIndexTreeNo:Int?)throws{
        do{
            if siteIndexTreeNo != nil {
                self.siteIndexTreeNo = siteIndexTreeNo!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setelevation(elevation:Double?)throws{
        do{
            if elevation != nil {
                self.elevation = elevation!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setutmEasting(utmEasting:Double?)throws{
        do{
            if utmEasting != nil {
                self.utmEasting = utmEasting!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setutmNorthing(utmNorthing:Double?)throws{
        do{
            if utmNorthing != nil {
                self.utmNorthing = utmNorthing!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setutmZone(utmZone:Int?)throws{
        do{
            if utmZone != nil {
                self.utmZone = utmZone!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setalbersEasting(albersEasting:Double?)throws{
        do{
            if albersEasting != nil {
                self.albersEasting = albersEasting!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setalbersNorthing(albersNorthing:Double?)throws{
        do{
            if albersNorthing != nil {
                self.albersNorthing = albersNorthing!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setphoto1(photo1:String?)throws{
        do{
            if photo1 != nil {
                self.photo1 = photo1!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setphoto2(photo2:String?)throws{
        do{
            if photo2 != nil {
                self.photo2 = photo2!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
    func setplotSource(plotSource:Int?)throws{
        do{
            if plotSource != nil {
                self.plotSource = plotSource!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setcontractor(contractor:Int?)throws{
        do{
            if contractor != nil {
                self.contractor = contractor!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setsurveyor(surveyor:Int?)throws{
        do{
            if surveyor != nil {
                self.surveyor = surveyor!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setotherSurveyor(otherSurveyor:String?)throws{
        do{
            if otherSurveyor != nil {
                self.otherSurveyor = otherSurveyor!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setsurveyDate(surveyDate:String?)throws{
        do{
            if surveyDate != nil {
                self.surveyDate = surveyDate!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
//    func setrelocated(relocated:Int?)throws{
//        do{
//            if relocated != nil {
//                self.relocated = relocated!
//            }else{
//                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
//            }
//        }catch{
//            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
//        }
//    }
    func setnewLatitude(newLatitude:Double?)throws{
        do{
            if newLatitude != nil {
                self.newLatitude = newLatitude!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setnewLongitude(newLongitude:Double?)throws{
        do{
            if newLongitude != nil {
                self.newLongitude = newLongitude!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func settreeCount(treeCount:Double?)throws{
        do{
            if treeCount != nil {
                self.treeCount = treeCount!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setlidarTargetPlot(lidarTargetPlot:Int?)throws{
        do{
            if lidarTargetPlot != nil {
                self.lidarTargetPlot = lidarTargetPlot!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setgcpName(gcpName:Int?)throws{
        do{
            if gcpName != nil {
                self.gcpName = gcpName!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func settargetHeight(targetHeight:Double?)throws{
        do{
            if targetHeight != nil {
                self.targetHeight = targetHeight!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setheight(height:Double?)throws{
        do{
            if height != nil {
                self.height = height!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func settargetLatitude(targetLatitude:Double?)throws{
        do{
            if targetLatitude != nil {
                self.targetLatitude = targetLatitude!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func settargetLongitude(targetLongitude:Double?)throws{
        do{
            if targetLongitude != nil {
                self.targetLongitude = targetLongitude!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func settargetElevation(targetElevation:Double?)throws{
        do{
            if targetElevation != nil {
                self.targetElevation = targetElevation!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setversion(version:Double?)throws{
        do{
            if version != nil {
                self.version = version!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setsamplingDate(samplingDate:String?)throws{
        do{
            if samplingDate != nil {
                self.samplingDate = samplingDate!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setisActive(isActive:Bool?)throws{
        do{
            if isActive != nil {
                self.isActive = isActive!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setcreatedAt(createdAt:String?)throws{
        do{
            if createdAt != nil {
                self.createdAt = createdAt!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setupdatedAt(updatedAt:String?)throws{
        do{
            if updatedAt != nil {
                self.updatedAt = updatedAt!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    func setdeletedAt(deletedAt:String?)throws{
        do{
            if deletedAt != nil {
                self.deletedAt = deletedAt!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
    func setisSynced(isSynced:Bool?)throws{
        do{
            if isSynced != nil {
                self.isSynced = isSynced!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
}
