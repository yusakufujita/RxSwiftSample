//
//  FilterViewController.swift
//  RxSwiftSample
//
//

import RxSwift
import UIKit

class FilterViewController: UIViewController {
    private let disposeBag = DisposeBag()

    override func viewDidLoad() {
        super.viewDidLoad()
        executeExample()
    }

    private func executeExample() {
        print("=== filterオペレータの例 ===\n")
        print("【重要】filterはObservableの流れから必要な値だけを選びます\n")
        Observable.of(1, 2, 3, 4, 5, 6)
            .filter { value in
                value % 2 == 0
            }
            .subscribe(onNext: { value in
                print(value)
            })
            .disposed(by: disposeBag)
    }
}
