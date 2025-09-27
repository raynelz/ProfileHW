//
//  AvatarButton.swift
//  ProfileHW
//
//  Created by Захар Литвинчук on 25.09.2025.
//

import SwiftUI

struct AvatarButton: View {
	let name: String
	let isSelected: Bool
	let action: () -> Void
	
    var body: some View {
		Button {
			action()
		} label: {
			VStack {
				Image(name)
					.resizable()
					.frame(width: 60, height: 60)
					.overlay {
						RoundedRectangle(cornerRadius: 40)
							.stroke(isSelected ? .blue : .clear, lineWidth: 3)
					}
				
				Text(name)
					.font(.footnote)
					.foregroundStyle(.black)
			}
		}
		.contentShape(.circle)
    }
}

#Preview {
	AvatarButton(name: "Avatar", isSelected: true) {
		print("ABOBA")
	}
}
