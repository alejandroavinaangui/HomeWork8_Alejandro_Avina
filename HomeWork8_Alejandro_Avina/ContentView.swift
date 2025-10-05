//
//  ContentView.swift
//  HomeWork8_Alejandro_Avina
//
//  Created by Alejandro Avina on 10/5/25.
//
//Assignment #8
//Explain which modification you made to the original app
// Added music list item and three genres with three different pictures
// created a music.json file as well
//Alejandro Avina
//Oct-5-2025

import SwiftUI

let menu = Bundle.main.decode([MenuSection].self,
                              from:"menu.json")
let music = Bundle.main.decode([MenuSection].self,
                               from:"music.json")

struct Detail: View{
    var body: some View {
        ForEach(menu) { section in
            NavigationLink(destination: {
                ForEach(section.items){ item in
                    HStack{
                        Text(item.name)
                        Text(item.description)
                    }}
            }){
                Text(section.name)
            }}
    }
}
struct musicDetail: View{
    var body: some View {
        ForEach(music) { section in
            NavigationLink(destination: {
                ForEach(section.items){ item in
                    HStack{
                        Text(item.name)
                        Image(item.thumbnailImage)
                            .resizable()
                            .frame(height:100)
                    }}
            }){
                Text(section.name)
            }}
    }
}

struct ContentView: View {
    var body: some View {
        
        NavigationView{
            List {
                
                HStack {
                    Image(systemName:"car.fill")
                    Text("Cars")
                }
                
                HStack {
                    Image(systemName:"house.fill")
                    Text("Home")
                }
                HStack {
                    Image(systemName:"figure.run")
                    Text("Fitness")
                }
                NavigationLink(destination:Detail()){
                    HStack {
                        Image(systemName:"fork.knife")
                        Text("Food")
                    }
                }
                NavigationLink(destination:musicDetail()){
                    HStack{
                        Image(systemName:"music.note")
                        Text("Music")
                    }
                    .navigationTitle("Menu")
                    
                }
            }
            
        }
    }
}

#Preview {
    ContentView()
}
