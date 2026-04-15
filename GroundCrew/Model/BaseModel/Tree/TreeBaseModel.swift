

import Foundation

class TreeBaseModel : Codable
{
    var age: Int64?
    var ageCorrected: Int64?
    var ageCounted: Int64?
    var allowanceRemoval : String?
    var annualCarbonSeq: Double?
    var barkBiomass: Double?
    var branchBiomass: Double?
    var carbonSequestration: Double?
    var carbonSequestrationRate: Double?
    var confirmClass : Int64?
    var createdAt: String?
    var customerId: Int64?
    var cwdBottomDiameter: Double?
    var cwdTopDiameter: Double?
    var deadTimberVolume: Double?
    var deletedAt: String?
    var diameter : Double?
    var diameterDbh: Double?
    var ecoType: String?
    var externalCsuId: String?
    var externalTreeId: Int64?
    var foliageBiomass: Double?
    var hardwoodClass : Int64?
    var id: Int64?
    var insurance : String?
    var isActive: Bool?
    var isSynced: Bool?
    var lastSyncAt: String?
    var layer: Int64?
    var length: String?
    var lifeTimeCarbonSeq: Double?
    var liveTimberVolume: Double?
    var name : String?
    var notes: String?
    var objectId: Int64?
    var plotId: Int64?
    var samplingDate: String?
    var shape: String?
    var siteIndex : Int64?
    var species: Int64?
    var status : String?
    var totalBiomass: Double?
    var treeHeight: Double?
    var treeLocationLatitude : Double?
    var treeLocationLongitude : Double?
    var treeX : Double?
    var treeY : Double?
    var treeZ : Double?
    var updatedAt: String?
    var version: Double?
    var wholeStemBiomass: Double?
    var treeImages:[Data]?
    var treeVideo:[Data]?
    
    init(){
        
    }
    func setId(id:Int64?)throws{
        do{
            if id != nil {
                self.id = id!
            }else if id == nil{
                self.id = AppSetting.getIntZero()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setPlotId(plotId:Int64?)throws{
        do{
            if plotId != nil {
                self.plotId = plotId!
            }else if plotId == nil{
                self.plotId = AppSetting.getIntZero()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setExternalTreeId(externalTreeId:Int64?)throws{
        do{
            if externalTreeId != nil {
                self.externalTreeId = externalTreeId!
            }else if externalTreeId == nil{
                self.externalTreeId = AppSetting.getIntZero()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setObjectId(objectId:Int64?)throws{
        do{
            if objectId != nil {
                self.objectId = objectId
            }else if objectId == nil{
                self.objectId = AppSetting.getIntOne()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setExternalCsuId(externalCsuId:String?)throws{
        do{
            if externalCsuId != nil {
                self.externalCsuId = externalCsuId
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setCustomerId(customerId:Int64?)throws{
        do{
            if customerId != nil {
                self.customerId = customerId
            }else if customerId == nil{
                self.customerId = AppSetting.getIntZero()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setAnnualCarbonSeq(annualCarbonSeq:Double?)throws{
        do{
            if annualCarbonSeq != nil {
                self.annualCarbonSeq = annualCarbonSeq
            }else if annualCarbonSeq == nil{
                self.annualCarbonSeq = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setBarkBiomass(barkBiomass:Double?)throws{
        do{
            if barkBiomass != nil {
                self.barkBiomass = barkBiomass
            }else if barkBiomass == nil{
                self.barkBiomass = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setBranchBiomass(branchBiomass:Double?)throws{
        do{
            if branchBiomass != nil {
                self.branchBiomass = branchBiomass
            }else if branchBiomass == nil{
                self.branchBiomass = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setDeadTimberVolume(deadTimberVolume:Double?)throws{
        do{
            if deadTimberVolume != nil {
                self.deadTimberVolume = deadTimberVolume
            }else if deadTimberVolume == nil{
                self.deadTimberVolume = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setEcoType(ecoType:String?)throws{
        do{
            if ecoType != nil {
                self.ecoType = ecoType
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setFoliageBiomass(foliageBiomass:Double?)throws{
        do{
            if foliageBiomass != nil {
                self.foliageBiomass = foliageBiomass
            }else if foliageBiomass == nil{
                self.foliageBiomass = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setLifeTimeCarbonSeq(lifeTimeCarbonSeq:Double?)throws{
        do{
            if lifeTimeCarbonSeq != nil {
                self.lifeTimeCarbonSeq = lifeTimeCarbonSeq
            }else if lifeTimeCarbonSeq == nil{
                self.lifeTimeCarbonSeq = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setLiveTimberVolume(liveTimberVolume:Double?)throws{
        do{
            if liveTimberVolume != nil {
                self.liveTimberVolume = liveTimberVolume
            }else if liveTimberVolume == nil{
                self.liveTimberVolume = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setTotalBiomass(totalBiomass:Double?)throws{
        do{
            if totalBiomass != nil {
                self.totalBiomass = totalBiomass
            }else if totalBiomass == nil{
                self.totalBiomass = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setTreeHeight(treeHeight:Double?)throws{
        do{
            if treeHeight != nil {
                self.treeHeight = treeHeight
            }else if treeHeight == nil{
                self.treeHeight = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setWholeStemBiomass(wholeStemBiomass:Double?)throws{
        do{
            if wholeStemBiomass != nil {
                self.wholeStemBiomass = wholeStemBiomass
            }else if wholeStemBiomass == nil{
                self.wholeStemBiomass = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setAgeCorrected(ageCorrected:Int64?)throws{
        do{
            if ageCorrected != nil {
                self.ageCorrected = ageCorrected
            }else if ageCorrected == nil{
                self.ageCorrected = AppSetting.getIntOne()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setAgeCounted(ageCounted:Int64?)throws{
        do{
            if ageCounted != nil {
                self.ageCounted = ageCounted
            }else if ageCounted == nil{
                self.ageCounted = AppSetting.getIntZero()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setCarbonSequestration(carbonSequestration:Double?)throws{
        do{
            if carbonSequestration != nil {
                self.carbonSequestration = carbonSequestration
            }else if carbonSequestration == nil{
                self.carbonSequestration = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setCarbonSequestrationRate(carbonSequestrationRate:Double?)throws{
        do{
            if carbonSequestrationRate != nil {
                self.carbonSequestrationRate = carbonSequestrationRate
            }else if carbonSequestrationRate == nil{
                self.carbonSequestrationRate = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setCwdBottomDiameter(cwdBottomDiameter:Double?)throws{
        do{
            if cwdBottomDiameter != nil {
                self.cwdBottomDiameter = cwdBottomDiameter
            }else if cwdBottomDiameter == nil{
                self.cwdBottomDiameter = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setCwdTopDiameter(cwdTopDiameter:Double?)throws{
        do{
            if cwdTopDiameter != nil {
                self.cwdTopDiameter = cwdTopDiameter
            }else if cwdTopDiameter == nil{
                self.cwdTopDiameter = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setDiameterDbh(diameterDbh:Double?)throws{
        do{
            if diameterDbh != nil {
                self.diameterDbh = diameterDbh
            }else if diameterDbh == nil{
                self.diameterDbh = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setShape(shape:String?)throws{
        do{
            if shape != nil {
                self.shape = shape
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setSpecies(species:Int64?)throws{
        do{
            if species != nil {
                self.species = species
            }else if species == nil{
                self.species = AppSetting.getIntZero()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setAge(age:Int64?)throws{
        do{
            if age != nil {
                self.age = age
            }else if age == nil{
                self.age = AppSetting.getIntZero()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setLayer(layer:Int64?)throws{
        do{
            if layer != nil {
                self.layer = layer
            }else if layer == nil{
                self.layer = AppSetting.getIntZero()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setLength(length:String?)throws{
        do{
            if length != nil {
                self.length = length
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setNotes(notes:String?)throws{
        do{
            if notes != nil {
                self.notes = notes
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setVersion(version:Double?)throws{
        do{
            if version != nil{
                self.version = version
            }else if version == nil{
                self.version = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setSamplingDate(samplingDate:String?)throws{
        do{
            if samplingDate != nil {
                self.samplingDate = samplingDate
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setIsActive(isActive:Bool?)throws{
        do{
            if isActive != nil {
                self.isActive = isActive
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setCreatedAt(createdAt:String?)throws{
        do{
            if createdAt != nil && createdAt != AppSetting.getBlankStringValue(){
                self.createdAt = createdAt
            }else if createdAt == nil || createdAt == AppSetting.getBlankStringValue() {
                self.createdAt = Date().convertDateToString()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setUpdatedAt(updatedAt:String?)throws{
        do{
            if updatedAt != nil {
                self.updatedAt = updatedAt
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setDeletedAt(deletedAt:String?)throws{
        do{
            if deletedAt != nil {
                self.deletedAt = deletedAt
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setLastSyncAt(lastSyncAt:String?)throws{
        do{
            if lastSyncAt != nil {
                self.lastSyncAt = lastSyncAt
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setIsSynced(isSynced:Bool?)throws{
        do{
            if isSynced != nil {
                self.isSynced = isSynced
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setImages(treeImages:[Data]?)throws{
        do{
            if treeImages != nil {
                self.treeImages = treeImages
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setVideo(treeVideo:[Data]?)throws{
        do{
            if treeVideo != nil {
                self.treeVideo = treeVideo
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    //allowanceRemoval
    func setAllowanceRemoval(allowanceRemoval:String?)throws{
        do{
            if allowanceRemoval != nil {
                self.allowanceRemoval = allowanceRemoval
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    //confirmClass
    func setConfirmClass(confirmClass:Int64?)throws{
        do{
            if confirmClass != nil {
                self.confirmClass = confirmClass
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    //diameter
    func setDiameter(diameter:Double?)throws{
        do{
            if diameter != nil {
                self.diameter = diameter
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    //hardwoodClass
    func setHardwoodClass(hardwoodClass:Int64?)throws{
        do{
            if hardwoodClass != nil {
                self.hardwoodClass = hardwoodClass
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    //insurance
    func setInsurance(insurance:String?)throws{
        do{
            if insurance != nil {
                self.insurance = insurance
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    //name
    func setName(name:String?)throws{
        do{
            if name != nil {
                self.name = name
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    //siteIndex
    func setSiteIndex(siteIndex:Int64?)throws{
        do{
            if siteIndex != nil {
                self.siteIndex = siteIndex
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    //status
    func setStatus(status:String?)throws{
        do{
            if status != nil {
                self.status = status
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    //treeLocationLatitude
    func setTreeLocationLatitude(treeLocationLatitude:Double?)throws{
        do{
            if treeLocationLatitude != nil {
                self.treeLocationLatitude = treeLocationLatitude
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    //treeLocationLongitude
    func setTreeLocationLongitude(treeLocationLongitude:Double?)throws{
        do{
            if treeLocationLongitude != nil {
                self.treeLocationLongitude = treeLocationLongitude
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    //treeX
    func setTreeX(treeX:Double?)throws{
        do{
            if treeX != nil {
                self.treeX = treeX
            }else if treeX == nil{
                self.treeX = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    //treeY
    func setTreeY(treeY:Double?)throws{
        do{
            if treeY != nil {
                self.treeY = treeY
            }else if treeY == nil{
                self.treeY = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    //treeZ
    func setTreeZ(treeZ:Double?)throws{
        do{
            if treeZ != nil {
                self.treeZ = treeZ
            }else if treeZ == nil{
                self.treeZ = AppSetting.getDoubleDefaultValue()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
}

