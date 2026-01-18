//
//  ErrorViewController.swift
//  RxSwiftSample
//
//

import RxCocoa
import RxSwift
import UIKit

class ErrorViewController: UIViewController {
    private let disposeBag = DisposeBag()

    @IBOutlet weak var fetchButton: UIButton!
    @IBOutlet weak var resultLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBindings()
    }

    private func setupUI() {
        resultLabel.text = "結果: 未実行"
    }

    private func setupBindings() {
        fetchButton.rx.tap
            .flatMapLatest { [weak self] _ -> Observable<String> in
                guard let self = self else { return Observable.empty() }

                return self.fetchData()
                    .catchAndReturn("エラーが発生しました(デフォルト値)")
            }
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] result in
                self?.resultLabel.text = "結果: \(result)"
                print("✅ 結果: \(result)")
            })
            .disposed(by: disposeBag)
    }

    private func fetchData() -> Observable<String> {
        return Observable<String>.create { observer in
            DispatchQueue.global().asyncAfter(deadline: .now() + 1.0) {
                let success = Int.random(in: 1...10) <= 5

                if success {
                    observer.onNext("データ取得成功")
                    observer.onCompleted()
                } else {
                    let error = NSError(
                        domain: "ErrorViewController",
                        code: 500,
                        userInfo: [NSLocalizedDescriptionKey: "サーバーエラー"]
                    )
                    observer.onError(error)
                }
            }
            return Disposables.create()
        }
    }
}
