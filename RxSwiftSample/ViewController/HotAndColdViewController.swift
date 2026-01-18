//
//  HotAndColdViewController.swift
//  RxSwiftSample
//
//

import RxSwift
import UIKit

class HotAndColdViewController: UIViewController {
    private let disposeBag = DisposeBag()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupBindings()
    }

    func setupBindings() {
        /// HOTとColdの違いについて知ろう
        // Coldの実装の処理
        let observable = Observable<Int>.create { observer in
            print("処理開始")
            observer.onNext(1)
            observer.onNext(2)
            observer.onCompleted()
            return Disposables.create()
        }

        // Hotの実装の処理
        let subject = PublishSubject<Int>()

        // Coldの実装の処理
        observable.subscribe { print("A:", $0) }
            .disposed(by: disposeBag)
        observable.subscribe { print("B:", $0) }
            .disposed(by: disposeBag)

        // Hotの実装の処理
        subject.onNext(1)
        subject.subscribe { print("A:", $0) }
            .disposed(by: disposeBag)
        subject.onNext(2)
        subject.subscribe { print("B:", $0) }
            .disposed(by: disposeBag)
        subject.onNext(3)
    }
}
