//
//  ContentView.swift
//  CoreDataDemo
//
//  Created by Project on 20/07/26.
//

import SwiftUI
import CoreData

struct ContentView: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var jokePunchline : String = ""
    @State private var jokeType : String = ""
    @State private var jokeSetup : String = ""
    
    var body: some View{
        NavigationStack{
            Form{
                Section("Type"){
                    TextField("Enter Type", text: $jokeType)
                        .padding(5)
                }
                Section("Setup"){
                    TextField("Enter Setup", text: $jokeSetup)
                    .padding(5)}
                Section("Punchline"){TextField("Enter Punchline", text: $jokePunchline)
                        .padding(5)
                }
                
                
                Button{
                    save()
                    print("Type:",jokeType)
                    print("Setup:",jokeSetup)
                    print("Punchline:",jokePunchline)
                    
                }label: {
                    Text("Add")
                }.buttonStyle(.glass)
                    .bold(true)
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    
            }.navigationTitle("Add Flower")
                .navigationBarTitleDisplayMode(.inline)
                            .toolbar {
                                ToolbarItem(placement: .cancellationAction) {
                                    Button("Cancel") { dismiss() }
                                }
                                ToolbarItem(placement: .confirmationAction) {
                                    Button("Save") { save() }
                                        .disabled(jokeType.trimmingCharacters(in: .whitespaces).isEmpty)
                                }
                            }
                
            }
           
        }
    private func save(){
        let newJoke = Joke(context: viewContext)
        newJoke.id = UUID()
        newJoke.type = jokeType.trimmingCharacters(in: .whitespaces)
        newJoke.setup = jokeSetup.trimmingCharacters(in: .whitespaces)
        newJoke.punchline = jokePunchline.trimmingCharacters(in: .whitespaces)
        
        do{
            try viewContext.save()
        } catch {
            print("Failed to save flower: \(error.localizedDescription)")
        }
        dismiss()
    }
}


#Preview {
    ContentView()
}
