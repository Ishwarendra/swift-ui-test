//
//  ContentView.swift
//  SwiftUITesting
//
//  Created by Ishwarendra Jha on 01/02/25.
//

import SwiftUI
import Contacts

struct ContactUIModel: Identifiable {
    var id: String
    var firstName: String
    var lastName: String
}

struct ContentView: View {
    @State var contacts: [ContactUIModel] = []
    @State var searchText: String = ""
    @State var filteredContacts: [ContactUIModel] = []

    public var body: some View {
        contentView()
            .task {
                await loadContacts()
                filteredContacts = contacts
            }
    }

    @ViewBuilder func contentView() -> some View {
        VStack {
            HStack {
                TextField("Fuzzy search", text: $searchText)
                Button("Done") {
                    handleSearchQuery(searchText)
                }

            }.padding()

            ScrollView {
                LazyVStack {
                    ForEach(filteredContacts) { contact in
                        Text("id: " + contact.id)
                        Text("firsName: " + contact.firstName)
                        Text("lastName: " + contact.lastName)

                        Divider()
                    }
                }
            }
        }
    }

    private func handleSearchQuery(_ query: String) {
        if query != "" {
            filteredContacts = SoundexUtil.shared.match(name: query, data: contacts)
        } else {
            filteredContacts = contacts
        }
    }

    private func loadContacts() async {
        do {
            let cnContact = try await ContactManager.shared.loadContacts()
            contacts = cnContact.compactMap {
                ContactUIModel(
                    id: $0.identifier,
                    firstName: $0.givenName,
                    lastName: $0.familyName
                )
            }
        } catch {
            print(error.localizedDescription)
        }
    }
}
