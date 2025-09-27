//
//  ContentView.swift
//  ProfileHW
//
//  Created by Захар Литвинчук on 25.09.2025.
//

import SwiftUI

struct ContentView: View {
	@State var selectedTab: Int = 0

	var body: some View {
		
		TabView(selection: $selectedTab) {
			NavigationStack {
				HomeView()
			}
			.tag(0)
			.tabItem {
				Image(systemName: "house.fill")
				Text("Home")
			}
			
			NavigationStack {
				ProfileView(viewModel: .init())
			}
			.tag(1)
			.tabItem {
				Image(systemName: "person.fill")
				Text("Profile")
			}
		}
	}
}

#Preview {
	NavigationStack {
		ContentView()
	}
}
