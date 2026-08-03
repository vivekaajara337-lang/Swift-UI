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
                NavigationLink("View all Saved Joke", destination: jokeList())
                NavigationLink("Add new Joke", destination: ContentView())
            }
            .navigationTitle("Some Jokes")
            .listStyle(.insetGrouped)
        }
    }
}

#Preview {
    HomeView()
}
