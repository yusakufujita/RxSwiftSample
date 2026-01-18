//
//  WithLatestFromViewController.swift
//  RxSwiftSample
//
//

import RxSwift
import UIKit

class WithLatestFromViewController: UIViewController {
    private let disposeBag = DisposeBag()

    override func viewDidLoad() {
        super.viewDidLoad()
        executeExample()
    }

    private func executeExample() {
        print("=== withLatestFromオペレーターの例 ===\n")
        print("【重要】トリガーが発行された時点での値Bの最新値が出力されます\n")

        let trigger = PublishSubject<Void>()
        let value = PublishSubject<String>()

        trigger
            .withLatestFrom(value)
            .subscribe(onNext: { latestValue in
                print(latestValue)
            })
            .disposed(by: disposeBag)

        value.onNext("b1")
        trigger.onNext(())
        value.onNext("b2")
        trigger.onNext(())
        value.onNext("b3")
        trigger.onNext(())
    }
}
