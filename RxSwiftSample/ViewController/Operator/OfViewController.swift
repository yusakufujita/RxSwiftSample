//
//  OfViewController.swift
//  RxSwiftSample
//
//

import UIKit
import RxSwift

class OfViewController: UIViewController {
    private let disposeBag = DisposeBag()

    override func viewDidLoad() {
        super.viewDidLoad()
        executeExample()
    }

    private func executeExample() {
        print("=== ofオペレーターの例 ===\n")
        print("【重要】ofはObservableの値を流します\n")
        Observable.of(1,2,3)
            .subscribe(onNext: { print($0) })
            .disposed(by: disposeBag)
    }
}
