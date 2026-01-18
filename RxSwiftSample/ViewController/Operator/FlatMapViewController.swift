//
//  FlatMapViewController.swift
//  RxSwiftSample
//
//

import RxSwift
import UIKit

class FlatMapViewController: UIViewController {
    private let disposeBag = DisposeBag()

    override func viewDidLoad() {
        super.viewDidLoad()
        executeExample()
    }

    private func executeExample() {
        print("=== flatMapオペレータの例 ===\n")
        print("【重要】flatMapはObservableの中から別のObservableを展開して1本の流れにします\n")

        let observable1 = Observable.of("1", "2", "3")
        let observable2 = Observable.of("4", "5")

        Observable.of(observable1, observable2)
            .flatMap { $0 }
            .subscribe(onNext: { value in
                print(value)
            })
            .disposed(by: disposeBag)
    }
}
