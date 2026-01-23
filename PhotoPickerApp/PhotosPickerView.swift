//
//  PhotosPickerView.swift
//  PhotoPickerApp
//
//  Created by Prajakta Pathak on 1/22/26.
//

import SwiftUI
import PhotosUI

struct PhotosPickerView: View {
   @StateObject private var viewModel = PhotosPickerViewModel()

    var body: some View {
        VStack(spacing: 40) {
            Text(" Photos Picking App")
                .font(.largeTitle)
                .padding()

            PhotosPicker(selection: $viewModel.selectedItems,
                         matching: .images) {

                Text("Click to select one or more photos!")
                    .foregroundStyle(.white)
                    .frame(width: 200, height: 50)
                    .background(.blue)
                    .cornerRadius(5)

            }

            if !viewModel.selectedImages.isEmpty {
                Text("You selected these images!")
                    .font(.title)
                    .padding()
            }

            ScrollView(.horizontal) {
                HStack(spacing: 10) {
                    ForEach(viewModel.selectedImages, id: \.self) { image in
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                            .cornerRadius(10)
                    }
                }
            }

            Spacer()
        }
    }
}

#Preview {
    PhotosPickerView()
}
