//
//  ProfileView.swift
//  ProfileHW
//
//  Created by Захар Литвинчук on 25.09.2025.
//

import SwiftUI

struct ProfileView: View {
	@StateObject var viewModel:  ProfileViewModel
	

	var body: some View {
		List {
			headerSection
			
			Section {
				ForEach(viewModel.friendsList) { friend in
					friendCell(model: friend)
				}
			}
		}
		.navigationTitle("Профиль")
		.sheet(isPresented: $viewModel.presentSheet) {
			NavigationStack {
				EditProfileView()
			}
		}
		.navigationDestination(item: $viewModel.selectedFriend) { selectedFriend in
			ProfileDetailView(model: selectedFriend)
		}
	}
	
	private var headerSection: some View {
		Section {
			HStack(spacing: 16) {
				Image(viewModel.user.image)
					.resizable()
					.frame(width: 60, height: 60)
				Text(viewModel.user.fullName)
					.font(.title3)
					.fontWeight(.semibold)
			}

			Button {
				viewModel.openSheet()
			} label: {
				HStack {
					Text("Редактировать профиль")
					Spacer()
					Image(systemName: "chevron.right")
				}
			}
		}
	}
	
	private func friendCell(model: UserModel) -> some View {
		Button {
			viewModel.selectedFriend = model
		} label: {
			HStack(spacing: 16) {
				Image(model.image)
					.resizable()
					.frame(width: 30, height: 30)
				
				Text(model.fullName)
					.font(.body)
					.fontWeight(.semibold)
				
				Spacer()
				
				Image(systemName: "chevron.right")
			}
		}
		.buttonStyle(.plain)
	}
}

#Preview {
	NavigationStack {
		ProfileView(viewModel: .init())
	}
}
