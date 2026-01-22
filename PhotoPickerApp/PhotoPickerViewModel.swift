//
//  PhotoPickerViewModel.swift
//  PhotoPickerApp
//
//  Created by Prajakta Pathak on 1/22/26.
//

import Foundation
import SwiftUI
import Combine
import PhotosUI

@MainActor
final class PhotoPickerViewModel: ObservableObject {
    @Published private(set) var selectedImage: UIImage? = nil
    @Published var pickerItem: PhotosPickerItem? = nil {
        didSet {
            setImage(from: pickerItem)
        }
    }

    func setImage(from selection: PhotosPickerItem?) {
        guard let selectedPickerItem = selection else {
            return
        }

        Task {
            if let data = try? await selectedPickerItem.loadTransferable(type: Data.self) {
                selectedImage = UIImage(data: data)
                return
            }
        }
    }
}

