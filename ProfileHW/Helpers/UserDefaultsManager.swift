//
//  UserDefaultsManager.swift
//  ProfileHW
//
//  Created by Захар Литвинчук on 27.09.2025.
//

import Foundation

final class UserDefaultsManager {

	static let shared = UserDefaultsManager()

	func getUser() -> UserModel {
		let decoder = PropertyListDecoder()
		
		if let data = UserDefaults.standard.value(forKey: "User") as? Data {
			let user = try? decoder.decode(UserModel.self, from: data)
			return user ?? .init(image: "Avatar", fullName: "No FIO")
		}
		
		return .init(image: "Avatar", fullName: "No FIO")
	}

	func setUser(new user: UserModel) {
		let encoder = PropertyListEncoder()
		UserDefaults.standard.set(try? encoder.encode(user), forKey: "User")
	}

}
