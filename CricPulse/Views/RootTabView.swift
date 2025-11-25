//
//  RootTabView.swift
//  CricPulse
//
//  Created by Maharshi Trivedi
//
import SwiftUI

struct RootTabView: View {

    
    @StateObject private var favorites = FavoritesStore()

    var body: some View {
        TabView {

           
            ContentView()
                .environmentObject(favorites)
                .tabItem {
                    Label("Live", systemImage: "dot.radiowaves.left.and.right")
                    
                }

           
            FixtureView()
                .environmentObject(favorites)
                .tabItem {
                    Label("Fixtures", systemImage: "calendar")
                      
                }

           
            ResultsView()
                .environmentObject(favorites)
                .tabItem {
                    Label("Results", systemImage: "flag.checkered")
                }
        }
        .tint(Color.purple) 
    }
}

#Preview {
    RootTabView()
}

