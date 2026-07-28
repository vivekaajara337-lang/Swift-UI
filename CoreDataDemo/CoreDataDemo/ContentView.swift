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
    
    @State private var flowerSeason : BloomSeason = .spring
    @State private var flowerName : String = ""
    @State private var flowerType : String = ""
    @State private var flowerColor : String = ""
    
    var body: some View{
        NavigationStack{
            Form{
                Section("Name"){
                    TextField("Enter Flower Name", text: $flowerName)
                        .padding(5)
                }
                Section("Type"){
                    TextField("Enter Flower Type", text: $flowerType)
                    .padding(5)}
                Section("Color"){TextField("Enter Flower Color", text: $flowerColor)
                        .padding(5)
                }
                
                Section("Season"){
                    Picker("Season", selection: $flowerSeason) {
                        ForEach(BloomSeason.allCases) { season in
                            Text(season.rawValue).tag(season)
                        }
                    }
                }
                
                Button{
                    save()
                    print("Name:",flowerName)
                    print("Season:",flowerSeason)
                    print("Type:",flowerType)
                    print("Color:",flowerColor)
                    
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
                                        .disabled(flowerName.trimmingCharacters(in: .whitespaces).isEmpty)
                                }
                            }
                
            }
           
        }
    private func save(){
        let newFlower = Flower(context: viewContext)
        newFlower.id = UUID()
        newFlower.flowerName = flowerName.trimmingCharacters(in: .whitespaces)
        newFlower.season = flowerSeason.rawValue
        newFlower.type = flowerType.trimmingCharacters(in: .whitespaces)
        newFlower.color = flowerColor.trimmingCharacters(in: .whitespaces)
        
        do{
            try viewContext.save()
        } catch {
            print("Failed to save flower: \(error.localizedDescription)")
        }
        dismiss()
    }
}

enum BloomSeason: String, CaseIterable, Identifiable {
    case spring = "Spring"
    case summer = "Summer"
    case fall = "Fall"
    case winter = "Winter"
    case yearRound = "Year-Round"

    var id: String { rawValue }
}

#Preview {
    ContentView()
}
