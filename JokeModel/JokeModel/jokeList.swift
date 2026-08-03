//
//  flowerList.swift
//  CoreDataDemo
//
//  Created by Project on 22/07/26.
//

import SwiftUI
import CoreData

struct jokeList: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Joke.id, ascending: true)],
        animation: .default
    )
    
    private var jokes: FetchedResults<Joke>
    
    var body: some View {
        NavigationStack{
            List{
                ForEach(jokes){
                    joke in
                    VStack(alignment: .leading, spacing: 4){
                        Text(joke.type ?? "Unnamed")
                            .font(.headline)
                        Text("Setup: \(joke.setup ?? "-")")
                            .font(.subheadline)
                        Text("Punchline: \(joke.punchline ?? "-")")
                            .font(.subheadline)
                    }.padding()
                }.onDelete(perform: deleteJoke(at:))
            }.navigationTitle("Jokes")
        }
    }
    func deleteJoke(at offset: IndexSet){
        offset.map { jokes[$0] }.forEach(viewContext.delete)
        do{
            try viewContext.save()
        }catch {
            print("Failed to delete Joke: \(error.localizedDescription)")
        }
    }
}

#Preview {
    jokeList()
}
