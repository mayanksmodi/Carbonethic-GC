//
//  LoginDataModel.swift
//  GroundCrew
//
//  Created by Mayank Modi on 13/09/22.
//

import Foundation

// MARK: - LoginDataModel
struct LoginDataModel: Codable {
    let statusCode: Int
    let data: LoginData
}

// MARK: - DataClass
struct LoginData: Codable {
    let email, message: String
    let id: Int
    let userName: String
    let firstName, lastName, profileImageURL, userType: JSONNull?
    let registeredAt, lastLoginAt: String
    let phoneNumber, registrationClient, registrationStep, companyName: JSONNull?
    let designation: JSONNull?
    let isActive: Bool
    let roleID, deletedAt: JSONNull?
    let createdAt, updatedAt: String
    let isVerified: Bool

    enum CodingKeys: String, CodingKey {
        case email, message, id, userName, firstName, lastName
        case profileImageURL = "profileImageUrl"
        case userType, registeredAt, lastLoginAt, phoneNumber, registrationClient, registrationStep, companyName, designation, isActive
        case roleID = "roleId"
        case deletedAt, createdAt, updatedAt, isVerified
    }
}

class JSONNull: Codable, Hashable {

    public static func == (lhs: JSONNull, rhs: JSONNull) -> Bool {
        return true
    }

    public func hash(into hasher: inout Hasher) {
            hasher.combine(0)
    }

    public init() {}

    public required init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if !container.decodeNil() {
            throw DecodingError.typeMismatch(JSONNull.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for JSONNull"))
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encodeNil()
    }
}
