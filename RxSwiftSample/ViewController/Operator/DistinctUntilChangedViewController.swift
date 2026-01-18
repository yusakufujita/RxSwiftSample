//
//  DistinctUntilChangedViewController.swift
//  RxSwiftSample
//
//

import RxSwift
import UIKit

class DistinctUntilChangedViewController: UIViewController {
  private let disposeBag = DisposeBag()

  override func viewDidLoad() {
    super.viewDidLoad()
    executeExample()
  }

  private func executeExample() {
    print("=== distinctUntilChangedオペレーターの例 ===\n")
    print("【重要】distinctUntilChangedは連続して同じ値が来た場合、最初の1つだけを流します\n")

    Observable.of("A", "A", "B", "B", "B", "C", "C")
      .distinctUntilChanged()
      .subscribe(onNext: { value in
        print(value)
      })
      .disposed(by: disposeBag)
  }
}
