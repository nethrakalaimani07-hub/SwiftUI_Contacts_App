//
//  ContentView.swift
//  App_01
//
//  Created by Nethra Kalaimani on 23/10/26.
//
//
import SwiftUI

struct ContentView: View {

    @Environment(ContactViewModel.self) private var viewModel: ContactViewModel

    private enum AppTab: Hashable {
        case all
        case favourites
        case settings
        case login
    }

    @State private var selectedTab: AppTab = .all
    
    @State private var allTabID = UUID()
    @State private var favouritesTabID = UUID()
    @State private var settingsTabID = UUID()
    @State private var loginTabID = UUID()

    @AppStorage("selectedTheme") private var selectedThemeRawValue: String = AppTheme.classic.rawValue

    var body: some View {

        TabView(selection: $selectedTab) {
            
            Tab("All", systemImage: "person.fill", value: AppTab.all) {
                NavigationStack {
                    AllContactsView()
                }
                .tint(Color.appPrimary)
                .id(allTabID)
            }
            
            Tab("Favourites", systemImage: "star.fill", value: AppTab.favourites) {
                NavigationStack {
                    FavouritesView()
                }
                .tint(Color.appPrimary)
                .id(favouritesTabID)
            }

            Tab("Settings", systemImage: "gearshape.fill", value: AppTab.settings) {
                NavigationStack {
                    AppSettingsView()
                }
                .tint(Color.appPrimary)
                .id(settingsTabID)
            }
            
            Tab("Login", systemImage: "rectangle.portrait.and.arrow.right", value: AppTab.login) {
                NavigationStack {
                    LoginTabView()
                }
                .tint(Color.appPrimary)
                .id(loginTabID)
            }
            
        }
        .tabBarMinimizeBehavior(.never)
        .tint(Color.appPrimary)
        .id(selectedThemeRawValue)
        .onChange(of: selectedTab) { oldTab, newTab in
            switch oldTab {
            case .all:
                allTabID = UUID()
            case .favourites:
                favouritesTabID = UUID()
            case .settings:
                settingsTabID = UUID()
            case .login:
                loginTabID = UUID()
            }
        }
    }
}


#Preview {
    ContentView()
}



//
//struct ContentView: View {
//    let viewModel: ContactViewModel
//    @State private var selectedTab: Int = 0
//
//    var body: some View {
//        TabView(selection: $selectedTab) {
//
//            Tab("All", systemImage: "person.fill", value: 1) {
//                NavigationStack {
//                    ContactsView(viewModel: viewModel)
//                }
//            }
//
//            Tab("Favourites", systemImage: "heart.fill", value: 0) {
//                NavigationStack {
//                    FavouritesView(viewModel: viewModel)
//                }
//            }
//        }
//        .tabBarMinimizeBehavior(.never)
//    }
//}



// Deprecated :
/*
TabView {
    ContactsView()
        .tabItem {
            Label("Contacts", systemImage: "person")
        }
    
    FavouritesView()
        .tabItem{
            Label("Favourites", systemImage: "heart.fill")
        }
}
*/
