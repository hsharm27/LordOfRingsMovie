//
//  ViewState.swift
//  LordOfTheRings
//
//  Created by Harsh on 07/08/25.
//

import Foundation
import Combine

enum ViewState<T> {
    case loading
    case success(T)
    case empty
    case failure(String)
}

class BaseViewModel<T>: ObservableObject {
    @Published var state: ViewState<[T]> = .loading
    @Published var showError = false
    
    var cancellables = Set<AnyCancellable>()
    
    func setLoading() {
        state = .loading
    }
    
    func setSuccess(_ data: [T]) {
        state = .success(data)
    }
    
    func setEmpty() {
        state = .empty
    }
    
    func setError(_ error: String) {
        showError = true
        state = .failure(error)
    }
}
