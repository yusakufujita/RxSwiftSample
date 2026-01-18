//
//  MVVMViewModel.swift
//  RxSwiftSample
//
//

import RxSwift

class MVVMViewModel {
    func fetchUserData(name: String) -> Observable<String> {
        return Observable<String>.create { observer in
            DispatchQueue.global().asyncAfter(deadline: .now() + 1.0) {
                let result = "こんにちは、\(name)さん！"
                observer.onNext(result)
                observer.onCompleted()
            }
            return Disposables.create()
        }
    }
}

