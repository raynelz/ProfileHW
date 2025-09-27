//
//  ProfileViewModel.swift
//  ProfileHW
//
//  Created by Захар Литвинчук on 25.09.2025.
//

import Foundation
import Combine

final class ProfileViewModel: ObservableObject {
	
	@Published private(set) var user: UserModel = UserDefaultsManager.shared.getUser()
	@Published var presentSheet: Bool = false
	@Published var selectedFriend: UserModel?
	
	@Published private(set) var friendsList: [UserModel] = [
		.init(image: "Avatar", fullName: "Литвинчук Захар"),
		.init(image: "Avatar2", fullName: "Крамаренко Алина"),
		.init(image: "Avatar3", fullName: "Храмов Глеб"),
		.init(image: "Avatar4", fullName: "Никулин Станислав")
	]
	
	func openSheet() {
		presentSheet = true
	}
	/*
	 TODO:
		- Cоздать функцию для открытия модального экрана (sheet)
		- Сделать так чтобы локально ты хранил информацию о пользователе
		- Динамически реагировать на изменение модели пользователя
	 */
}
