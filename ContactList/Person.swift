//
//  Person.swift
//  ContantList
//
//  Created by afon.com on 21.09.2025.
//

struct Person: Identifiable {
    
    let id: Int
    let name: String
    let surname: String
    let email: String
    let phoneNumber: String
    
    var fullName: String {
        "\(name) \(surname)"
    }
    
    static func getContactList() -> [Person] {
       
        var persons: [Person] = []
        
        let name = DataStore.shared.name.shuffled()
        let surname = DataStore.shared.surname.shuffled()
        let emails = DataStore.shared.emails.shuffled()
        let phones = DataStore.shared.phone.shuffled()
        
        for index in 0..<name.count {
            let person = Person(
                id: index + 1,
                name: name[index],
                surname: surname[index],
                email: emails[index],
                phoneNumber: phones[index]
            )
            
            persons.append(person)
        }
        return persons
    }
}
