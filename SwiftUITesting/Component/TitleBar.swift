//
//  TitleBar.swift
//  SwiftUITesting
//
//  Created by Ishwarendra Jha on 08/10/25.
//

import SwiftUI

struct TitleBar: View {
    let height: CGFloat
    let color: Color

    var body: some View {
        color.frame(height: height)
    }
}
