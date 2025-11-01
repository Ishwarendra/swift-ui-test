//
//  ContactManager.swift
//  SwiftUITesting
//
//  Created by Ishwarendra Jha on 01/11/25.
//

import Contacts

final class ContactManager {
    static let shared = ContactManager()
    private let store = CNContactStore()

    private init() {}

    // MARK: - Public API
    func loadContacts() async throws -> [CNContact] {
        try await requestAccessIfNeeded()

        let keysToFetch: [CNKeyDescriptor] = [
            CNContactGivenNameKey as CNKeyDescriptor,
            CNContactFamilyNameKey as CNKeyDescriptor,
            CNContactPhoneNumbersKey as CNKeyDescriptor,
            CNContactEmailAddressesKey as CNKeyDescriptor
        ]

        let fetchRequest = CNContactFetchRequest(keysToFetch: keysToFetch)
        var contacts: [CNContact] = []

        try store.enumerateContacts(with: fetchRequest) { contact, _ in
            contacts.append(contact)
        }

        return contacts
    }

    // MARK: - Private Helpers
    private func requestAccessIfNeeded() async throws {
        let status = CNContactStore.authorizationStatus(for: .contacts)

        switch status {
        case .notDetermined:
            try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Void, Error>) in
                store.requestAccess(for: .contacts) { granted, error in
                    if let error = error {
                        continuation.resume(throwing: error)
                    } else if granted {
                        continuation.resume(returning: ())
                    } else {
                        continuation.resume(throwing: NSError(domain: "ContactManager", code: 1, userInfo: [
                            NSLocalizedDescriptionKey: "Access to contacts denied"
                        ]))
                    }
                }
            }

        case .restricted, .denied:
            throw NSError(domain: "ContactManager", code: 2, userInfo: [
                NSLocalizedDescriptionKey: "Access to contacts restricted or denied"
            ])

        case .authorized, .limited:
            return
        @unknown default:
            return
        }
    }
}
