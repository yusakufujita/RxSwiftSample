//
//  BehaviorSubjectViewController.swift
//  RxSwiftSample
//
//

import RxSwift
import UIKit

class BehaviorSubjectViewController: UIViewController {
    private let disposeBag = DisposeBag()
    private let textSubject = BehaviorSubject<String>(value: "初期値")

    override func viewDidLoad() {
        super.viewDidLoad()
        executeExample()
    }

    private func setupBindings() {
        let observable = textSubject.asObservable()

        observable
            .observe(on: MainScheduler.instance)
            .subscribe(
                onNext: { text in
                    print("✅ onNext:", text)
                },
                onError: { error in
                    print("❌ onError:", error)
                },
                onCompleted: {
                    print("✅ 完了")
                }
            )
            .disposed(by: disposeBag)
    }

    private func executeExample() {
        print("=== BehaviorSubjectの例 ===\n")
        print("【重要】BehaviorSubjectは初期値を持ち、購読時に最新値を即座に受け取れます\n")

        print("📤 購読前に値を発行: 1")
        textSubject.onNext("1")

        print("📤 購読後に値を発行: 2")
        self.textSubject.onNext("2")

        print("📤 購読前に値を発行: 3")
        self.textSubject.onNext("3")

        print("📥 購読を開始します\n")
        setupBindings()

        print("📤 購読後に値を発行: 4")
        textSubject.onNext("4")

        print("📤 購読後に値を発行: 5")
        textSubject.onNext("5")

        print("📤 購読後に値を発行: 6")
        textSubject.onNext("6")

        print("📤 完了を通知")
        textSubject.onCompleted()

    }
}
