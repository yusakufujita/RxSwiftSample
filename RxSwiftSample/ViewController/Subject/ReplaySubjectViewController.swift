//
//  ReplaySubjectViewController.swift
//  RxSwiftSample
//
//
//

import RxSwift
import UIKit

class ReplaySubjectViewController: UIViewController {
    private let disposeBag = DisposeBag()
    private let textSubject = ReplaySubject<String>.createUnbounded()
    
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
        print("=== ReplaySubjectの例===\n")
        print("【重要】ReplaySubjectは過去の値を保持し、購読時にそれらを順番に流します\n")

        print("📤 購読前に値を発行: 1")
        textSubject.onNext("1")

        print("📤 購読前に値を発行: 2")
        textSubject.onNext("2")

        print("📤 購読前に値を発行: 3")
        textSubject.onNext("3")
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
