//
//  ProfileModel.swift
//  ProfileHW
//
//  Created by Захар Литвинчук on 25.09.2025.
//

import Foundation

struct UserModel: Codable, Identifiable, Hashable {
	var id = UUID()
	var image: String
	var fullName: String
}
