//
//  ProfileDetailView.swift
//  ProfileHW
//
//  Created by Захар Литвинчук on 27.09.2025.
//

import SwiftUI

struct ProfileDetailView: View {
	let model: UserModel
	
    var body: some View {
		VStack(spacing: 24) {
			Image(model.image)
				.resizable()
				.frame(width: 150, height: 150)

			Text(model.fullName)
				.font(.title)
				.fontWeight(.bold)

			Spacer()
		}
		.padding(.top, 10)
		.frame(maxWidth: .infinity, maxHeight: .infinity)
    }
	
}

#Preview {
	ProfileDetailView(model: .init(image: "Avatar", fullName: "Bla bla"))
}
