//
//  CompactMapViewController.swift
//  RxSwiftSample
//
//

import UIKit
import RxSwift

class CompactMapViewController: UIViewController {
    private let disposeBag = DisposeBag()

    override func viewDidLoad() {
        super.viewDidLoad()
        executeExample()
    }

    private func executeExample() {
        print("=== compacetMapオペレータの例 ===\n")
        print("【重要】compactMapは値を変換し、nilになったものは自動的に除外します\n")
        Observable.of("1", nil, "3", "a", "5")
            .compactMap { $0 }
            .compactMap { Int($0) }
            .subscribe(onNext: { value in
                print(value)
            })
            .disposed(by: disposeBag)

    }
}
