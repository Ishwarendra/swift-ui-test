//
//  TestView.swift
//  SwiftUITesting
//
//  Created by Ishwarendra Jha on 18/04/25.
//

import SwiftUI

struct TestView: View {
    let elements: [String] = ["First", "Second", "Third", "Fourth", "Fifth"]

    var body: some View {
        Menu {
            ForEach(elements, id: \.self) { row in

                Button() {
                    //Action
                    print("Pressed")
                } label: {
                    HStack {
                        Text(row)
                            .font(.system(size: 14.0, weight: .medium, design: .default))
                            .foregroundColor(.black)
                            .multilineTextAlignment(.leading)

                        Spacer()
                    }
                }
            }

        } label: {
            Button("hihi") {}
        }
    }

    @ViewBuilder func menu() -> some View {
        Menu {
            ForEach(elements, id: \.self) { row in
                Button() {

                } label: {
                    HStack {
                        Text(row)
                            .font(.system(size: 14.0, weight: .medium, design: .default))
                            .foregroundColor(.black)
                            .multilineTextAlignment(.leading)

                        Spacer()
                    }
                }
            }

        } label: {
            Button("hihi") {}
        }
    }
}

#Preview {
    TestView()
}
