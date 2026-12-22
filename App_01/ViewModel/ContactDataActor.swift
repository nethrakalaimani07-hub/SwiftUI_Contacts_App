//
//  ContactDataActor.swift
//  App_01
//

import Foundation
import SwiftData

@ModelActor
actor ContactDataActor {

    func addContact(
        id: UUID,
        firstName: String,
        lastName: String?,
        phoneEntries: [PhoneEntry],
        email: String?,
        address: String?,
        note: String?,
        birthday: Date?,
        additionalEmails: [String],
        profileImageData: Data?
    ) throws {
        let newContact = Contact(
            id: id,
            firstName: firstName,
            lastName: lastName,
            email: email,
            phoneEntries: phoneEntries,
            address: address,
            note: note,
            birthday: birthday,
            additionalEmails: additionalEmails,
            profileImageData: nil
        )

        if let profileImageData {
            let fileName = try ContactImageStorage.saveImage(profileImageData, for: id)
            newContact.profileImageFilename = fileName
        }

        modelContext.insert(newContact)
        try modelContext.save()
    }

    func updateContact(
        id: UUID,
        firstName: String,
        lastName: String?,
        phoneEntries: [PhoneEntry],
        email: String?,
        address: String?,
        note: String?,
        birthday: Date?,
        additionalEmails: [String],
        profileImageData: Data?
    ) throws {
        let descriptor = FetchDescriptor<Contact>(
            predicate: #Predicate { $0.id == id }
        )

        guard let contact = try modelContext.fetch(descriptor).first else { return }

        contact.firstName = firstName
        contact.lastName = lastName
        contact.phoneEntries = phoneEntries
        contact.email = email
        contact.address = address
        contact.note = note
        contact.birthday = birthday
        contact.additionalEmails = additionalEmails
        contact.profileImageData = profileImageData

        try modelContext.save()
    }

    func deleteContact(id: UUID) throws {
        let descriptor = FetchDescriptor<Contact>(
            predicate: #Predicate { $0.id == id }
        )

        guard let contact = try modelContext.fetch(descriptor).first else { return }

        if let fileName = contact.profileImageFilename {
            try? ContactImageStorage.deleteImage(named: fileName)
        }

        modelContext.delete(contact)
        try modelContext.save()
    }
}
