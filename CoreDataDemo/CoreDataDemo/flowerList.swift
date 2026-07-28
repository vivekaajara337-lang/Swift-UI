//
//  flowerList.swift
//  CoreDataDemo
//
//  Created by Project on 22/07/26.
//

import SwiftUI
import CoreData

struct flowerList: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Flower.flowerName, ascending: true)],
        animation: .default
    )
    
    private var flowers: FetchedResults<Flower>
    
    var body: some View {
        NavigationStack{
            List{
                ForEach(flowers){
                    flower in
                    VStack(alignment: .leading, spacing: 4){
                        Text(flower.flowerName ?? "Unnamed")
                            .font(.headline)
                        Text("Type: \(flower.type ?? "-")")
                            .font(.subheadline)
                        Text("Color: \(flower.color ?? "-")")
                            .font(.subheadline)
                        Text("Season: \(flower.season ?? "-")")
                            .font(.subheadline)
                    }.padding()
                }.onDelete(perform: deleteFlowers(at:))
            }.navigationTitle("Flowers")
        }
    }
    func deleteFlowers(at offset: IndexSet){
        offset.map { flowers[$0] }.forEach(viewContext.delete)
        do{
            try viewContext.save()
        }catch {
            print("Failed to delete flowers: \(error.localizedDescription)")
        }
    }
}

#Preview {
    flowerList()
}
