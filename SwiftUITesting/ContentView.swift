//
//  ContentView.swift
//  SwiftUITesting
//
//  Created by Ishwarendra Jha on 01/02/25.
//

import SwiftUI

struct ContentView: View {
    @Namespace var topID
    @Namespace var bottomID

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                Button("Scroll to Bottom") {
                    withAnimation {
                        proxy.scrollTo(bottomID)
                    }
                }
                .id(topID)


                VStack(spacing: 0) {
                    ForEach(0..<100) { i in
                        color(fraction: Double(i) / 100)
                            .frame(height: 32)
                    }
                }


                Button("Top") {
                    withAnimation {
                        proxy.scrollTo(topID)
                    }
                }
                .id(bottomID)
            }
        }
    }


    func color(fraction: Double) -> Color {
        Color(red: fraction, green: 1 - fraction, blue: 0.5)
    }
}

//struct ContentView: View {
//    var body: some View {
//        SmoothCollapsingHeaderView()
//    }
//}

import SwiftUI

struct SmoothCollapsingHeaderView: View {
    @State private var showHeader = true
    @FocusState private var isSearchFocused: Bool

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                PageHeader2()
                    .frame(maxWidth: .infinity)
                    .frame(height: showHeader ? 120 : 0) // collapsing frame
                    .clipped() // prevent overflow during animation
                    .opacity(showHeader ? 1 : 0)
                    .layoutPriority(showHeader ? 1 : 0) // helps layout transition
                    .animation(.easeInOut(duration: 0.3), value: showHeader)


                LazyVStack(spacing: 8, pinnedViews: .sectionHeaders) {
                    Section {
                        ForEach(0..<20) { i in
                            Text("Item \(i)")
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(8)
                        }
                    } header: {
                        SearchBar2()
                            .focused($isSearchFocused)
                            .onChange(of: isSearchFocused) { focused in
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    showHeader = !focused
                                }
                            }
                    }
                }
                .padding()
            }
            .padding(.top, 0)
        }
        //.ignoresSafeArea(edges: .top)
    }
}

// Example placeholder components
struct PageHeader2: View {
    var body: some View {
        VStack {
            Text("Page Header")
                .font(.largeTitle)
                .fontWeight(.semibold)
            Text("Smooth collapse animation demo")
                .font(.subheadline)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.blue.opacity(0.2))
    }
}

struct SearchBar2: View {
    var body: some View {
        TextField("Search...", text: .constant(""))
            .textFieldStyle(.roundedBorder)
            .padding()
    }
}
