//
//  ScrollableStickeySearch.swift
//  SwiftUITesting
//
//  Created by Ishwarendra Jha on 08/10/25.
//

import SwiftUI

let totalItem: [String] = [ "Aarav","Aanya","Abhinav","Aditya","Aisha","Akash","Alisha","Amar","Amit","Ananya","Arjun","Aryan","Avni","Bhavya","Chetan","Darsh","Deepika","Dev","Divya","Esha","Farhan","Gaurav","Harsh","Ira","Ishaan","Jay","Jaya","Kabir","Karan","Kavya","Laksh","Madhav","Meera","Mohit","Naman","Neha","Ojas","Pari","Pranav","Radhika","Rahul","Raj","Rhea","Rohit","Saanvi","Samar","Tanvi","Tara","Vikram","Yash"
]

@available(iOS 16.0, *)
struct ScrollableStickeySearch: View {
    @State var searchText: String = ""
    @State var isFocused: Bool = false

    @State var items: [String] = []

    let topItemId = "topItemId"

    init() {

    }

    var body: some View {
        contentView()
            .onAppear {
                items = totalItem
            }
    }

    @ViewBuilder func contentView() -> some View {
        GeometryReader { geometry in
            let topInset: CGFloat = {
                if #available(iOS 17.0, *) {
                    return geometry.safeAreaInsets.top
                } else {
                    return 0
                }
            }()

            let titleBarHeight: CGFloat = isFocused ? topInset : 56 + topInset
            let titleBarColor: Color = isFocused ? .white : .green
            let scrollViewOffset: CGFloat = isFocused ? topInset : 56 + topInset
            ZStack(alignment: .top) {
                TitleBar(height: titleBarHeight, color: titleBarColor)
                    .zIndex(1)
                scrollView(topOffset: scrollViewOffset)
                    .zIndex(0.9)
            }
            .ignoresSafeArea(edges: .top)
            .background(.white)
        }
    }

    @ViewBuilder
    func scrollView(topOffset: CGFloat = 0) -> some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(spacing: 0, pinnedViews: .sectionHeaders) {
                    if !isFocused {
                        Section {
                            PageHeader(text: "Page Header")
                        }
                    }

                    Section(content: {
                        getItems()
                    }, header: {
                        SearchBar(searchText: $searchText, isFocused: $isFocused)
                    })
                }
            }.padding(.top, topOffset)
                .onChange(of: searchText) {
                    handleSearch(searchText: $0)
                    proxy.scrollTo(topItemId, anchor: .bottom)
                }
        }
    }

    @ViewBuilder
    func getItems() -> some View {
        Color.red.frame(height: 1)
            .id("topItemId")
        ForEach(0..<items.count, id: \.self) { index in
            getItem(items[index])
        }
    }

    @ViewBuilder
    func getItem(_ name: String) -> some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(.red.opacity(0.3))
            .frame(height: 48)
            .padding([.leading, .trailing], 16)
            .padding(.top, 8)
            .overlay {
                Text(name)
            }
    }

    func handleSearch(searchText: String) {
        items = totalItem.filter { searchText.count == 0 || $0.lowercased().contains(searchText.lowercased()) }
    }
}
