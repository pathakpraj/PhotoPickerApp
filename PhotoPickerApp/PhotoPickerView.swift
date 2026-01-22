//
//  PhotoPickerView.swift
//  PhotoPickerApp
//
//  Created by Prajakta Pathak on 1/22/26.
//

import SwiftUI
import PhotosUI

struct PhotoPickerView: View {
    @StateObject var viewModel = PhotoPickerViewModel()

    var body: some View {
        VStack(spacing: 40) {
            Text(" Photo Picking App")
                .font(.largeTitle)
                .padding()

            PhotosPicker(selection: $viewModel.pickerItem,
                         matching: .images) {

                Text("Click to pick a photo!")
                    .foregroundStyle(.white)
                    .frame(width: 200, height: 50)
                    .background(.blue)
                    .cornerRadius(5)

            }

            if let image = viewModel.selectedImage {
                VStack {
                    Text("You Selected!")
                        .font(.title)
                        .padding()
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .padding()
                }
            }
            Spacer()
        }

    }
}

#Preview {
    PhotoPickerView()
}
