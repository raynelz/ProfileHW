//
//  EditProfileViewModel.swift
//  ProfileHW
//
//  Created by Захар Литвинчук on 25.09.2025.
//

import Foundation
import Combine

final class EditProfileViewModel: ObservableObject {
	@Published var user: UserModel = UserDefaultsManager.shared.getUser()
	let avatars: [String] = ["Avatar", "Avatar2", "Avatar3", "Avatar4"]
	
	func saveNewUserData() {
		UserDefaultsManager.shared.setUser(new: user)
	}
}
