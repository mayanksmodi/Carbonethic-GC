//
//  LookupBaseModel.swift
//  GroundCrew
//
//  Created by Mayank Modi on 01/11/22.
//

import Foundation

class LookUpBaseModel : Codable
{
    var id: Int?
    var categoryId: Int?
    var value: String?
    var valueType: String?
    var descriptions: String?
    var createdAt: String?
    var updatedAt: String?
    var deletedAt: String?
    
//    init(id: Int?, categoryId: Int?, value: String?, valueType: String?, descriptions: String?, createdAt: String?, updatedAt: String?, deletedAt: String?){
//        self.id = id
//        self.categoryId = categoryId
//        self.value = value
//        self.valueType = valueType
//        self.descriptions = descriptions
//        self.createdAt = createdAt
//        self.updatedAt = updatedAt
//        self.deletedAt = deletedAt
//    }
    init(){
        
    }
    func setId(id:Int?)throws{
        do{
            if id != nil {
                self.id = id!
            }else if id == nil{
                self.id = AppSetting.getIntegerZero()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    
    func setCategoryId(categoryId:Int?)throws{
        do{
            if categoryId != nil {
                self.categoryId = categoryId!
            }else if categoryId == nil{
                self.categoryId = AppSetting.getIntegerZero()
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setValue(value:String?)throws{
        do{
            if value != nil {
                self.value = value
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setValueType(valueType:String?)throws{
        do{
            if valueType != nil {
                self.valueType = valueType
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetRequestModelMessage()!)
        }
    }
    func setDescriptions(descriptions:String?)throws{
        do{
            if descriptions != nil {
                self.descriptions = descriptions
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
}
