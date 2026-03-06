//
//  AppetizerListCell.swift
//  Appetizers
//
//  Created by Aman Verma on 04/03/26.
//

import SwiftUI

struct AppetizerListCell: View {
    let appetizer: Appetizer
    var body: some View {
        HStack{
            Image("sample-image")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 120, height: 90)
                .cornerRadius(8)
            VStack (alignment:.leading, spacing: 5) {
                Text(appetizer.name)
                    .font(.title2)
                    .fontWeight(.bold)
                Text("＄\(appetizer.price, specifier: "%.2f")")
                    .foregroundStyle(Color.secondary)
            }
            .padding(.leading)
                   
                   
        }
    }
}

#Preview {
    AppetizerListCell(appetizer: MockData.sampleAppetizers)
}
