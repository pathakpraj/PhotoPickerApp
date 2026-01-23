//
//  PhotosPickerViewModel.swift
//  PhotoPickerApp
//
//  Created by Prajakta Pathak on 1/22/26.
//

import Foundation
import SwiftUI
import Combine
import PhotosUI

@MainActor
final class PhotosPickerViewModel: ObservableObject {
    @Published private(set) var selectedImages: [UIImage] = []
    @Published var selectedItems: [PhotosPickerItem] = [] {
        didSet {
            setImages(from: selectedItems)
        }
    }

    func setImages(from selections: [PhotosPickerItem]) {
        if !selections.isEmpty {
            Task {
                for selection in selections {
                    if let data = try? await selection.loadTransferable(type: Data.self) {
                        if let selectedImage = UIImage(data: data) {
                            selectedImages.append(selectedImage)
                        }
                    }
                }
            }
        }
    }
}
