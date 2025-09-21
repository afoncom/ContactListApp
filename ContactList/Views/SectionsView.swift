//
//  SectionsView.swift
//  ContantList
//
//  Created by afon.com on 21.09.2025.
//

import SwiftUI

struct SectionsView: View {
    
    let contacts: [Person]
    
    var body: some View {
        NavigationStack{
            List(contacts) { person in
                Section(header: Text(person.fullName).font(.headline)) {
                    Label(person.phoneNumber, systemImage: "phone")
                    Label(person.email, systemImage: "tray")
                }
                .textCase(.none)
            }
            .listStyle(.plain)
            .navigationBarTitle("Contact List")
            
        }
        
    }
}

#Preview {
    SectionsView(contacts: Person.getContactList())
}
