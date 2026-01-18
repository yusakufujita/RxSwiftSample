//
//  EventViewController.swift
//  RxSwiftSample
//
//

import UIKit
import RxSwift

class EventViewController: UIViewController {
    private let disposeBag = DisposeBag()
    private let textSubject = PublishSubject<String>()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupBindings()
    }

    func setupBindings() {
        ///  イベントの動きの挙動について学ぼう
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

        textSubject.onNext("H")
        textSubject.onNext("He")
        textSubject.onNext("Hel")
        textSubject.onNext("Hell")
        textSubject.onNext("Hello")
        // MEMO: onCompletedとonErrorを使い分ける
//        textSubject.onCompleted()
        textSubject.onError(NSError(
            domain: "SampleError",
            code: 1,
            userInfo: [NSLocalizedDescriptionKey: "何か問題が発生しました"]
        ))
    }
}
