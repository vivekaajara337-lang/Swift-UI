//
//  flowerList.swift
//  CoreDataDemo
//
//  Created by Project on 22/07/26.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack{
            List{
                NavigationLink("View all Saved Flowers", destination: flowerList())
                NavigationLink("Add new Flowers", destination: ContentView())
            }
            .navigationTitle("Buy some Flowers")
            .listStyle(.insetGrouped)
        }
    }
}

#Preview {
    HomeView()
}
