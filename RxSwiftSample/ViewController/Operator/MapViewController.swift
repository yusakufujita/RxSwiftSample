//
//  MapViewController.swift
//  RxSwiftSample
//
//

import RxSwift
import UIKit

class MapViewController: UIViewController {
    private let disposeBag = DisposeBag()

    override func viewDidLoad() {
        super.viewDidLoad()
        executeExample()
    }

    private func executeExample() {
        print("=== mapオペレーターの例 ===\n")
        print("【重要】mapはObservableの値を変換します\n")

        Observable.of(1, 2, 3)
            .map { $0 * 10 }
            .subscribe(onNext: { value in
                print(value)
            })
            .disposed(by: disposeBag)
    }
}
