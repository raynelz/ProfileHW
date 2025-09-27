//
//  EditProfileView.swift
//  ProfileHW
//
//  Created by Захар Литвинчук on 25.09.2025.
//

import SwiftUI

struct EditProfileView: View {

	@StateObject private var viewModel = EditProfileViewModel()
	
	@State private var isSelected: Bool = false

	var body: some View {
		bodyView
			.navigationTitle("Изменение профиля")
	}
	
	private var bodyView: some View {
		VStack(alignment: .leading, spacing: 24) {
			fullNameSection
			avatarsSection

			Spacer()

			Button {
				viewModel.saveNewUserData()
			} label: {
				Text("Сохранить")
					.frame(maxWidth: .infinity)
					.padding(.vertical, 6)
			}
			.buttonStyle(.borderedProminent)
		}
		.padding(16)
	}
	
	private var fullNameSection: some View {
		VStack(alignment: .leading, spacing: 16) {
			Text("ФИО")
				.font(.headline)
			
			TextField("Новое фио", text: $viewModel.user.fullName)
				.textFieldStyle(.roundedBorder)
		}
	}
	
	private var avatarsSection: some View {
		VStack(alignment: .leading, spacing: 16) {
			Text("Выберите желаемый аватар")
				.font(.headline)
			HStack(spacing: 24) {
				ForEach(viewModel.avatars, id: \.self) { avatarName in
					AvatarButton(name: avatarName, isSelected: viewModel.user.image == avatarName ? true : false) {
						viewModel.user.image = avatarName
					}
				}
			}
		}
	}

}

#Preview {
	NavigationStack {
		EditProfileView()
	}
}
