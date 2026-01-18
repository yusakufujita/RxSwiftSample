//
//  APILoadingViewController.swift
//  RxSwiftSample
//
//

import RxSwift
import UIKit

class APILoadingViewController: UIViewController {
    private let disposeBag = DisposeBag()

    @IBOutlet weak var fetchButton: UIButton!
    @IBOutlet weak var loadingIndicator: UIActivityIndicatorView!
    @IBOutlet weak var resultLabel: UILabel!
    @IBOutlet weak var statusLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        loadingIndicator.hidesWhenStopped = true
        setupBindings()
    }

    private func setupBindings() {
        fetchButton.rx.tap
            .flatMapLatest { [weak self] _ -> Observable<APIResponse> in
                guard let self = self else { return Observable.empty() }

                self.loadingIndicator.startAnimating()
                self.fetchButton.isEnabled = false
                self.statusLabel.text = "通信中..."

                return self.fetchData()
                    .observe(on: MainScheduler.instance)
                    .catch { [weak self] error -> Observable<APIResponse> in
                        DispatchQueue.main.async {
                            self?.loadingIndicator.stopAnimating()
                            self?.fetchButton.isEnabled = true
                            self?.resultLabel.text = "結果: 失敗"
                            self?.statusLabel.text = "❌ 通信失敗"
                        }
                        return Observable.empty()
                    }
            }
            .subscribe(
                onNext: { [weak self] response in
                    self?.loadingIndicator.stopAnimating()
                    self?.fetchButton.isEnabled = true
                    self?.resultLabel.text = "結果: 成功 - \(response.title)"
                    self?.statusLabel.text = "✅ 通信成功"
                }
            )
            .disposed(by: disposeBag)
    }

    private func fetchData() -> Observable<APIResponse> {
        return Observable<APIResponse>.create { observer in
            DispatchQueue.global().asyncAfter(deadline: .now() + 2.0) {
                /// 擬似的なAPI通信の実装
                let success = Int.random(in: 1...10) <= 8

                if success {
                    let response = APIResponse(
                        id: Int.random(in: 1...1000),
                        title: "サンプルデータ",
                        description: "API通信が成功しました",
                        timestamp: Date()
                    )
                    observer.onNext(response)
                    observer.onCompleted()
                } else {
                    let error = NSError(
                        domain: "APILoadingViewController",
                        code: 500,
                        userInfo: [NSLocalizedDescriptionKey: "サーバーエラーが発生しました"]
                    )
                    observer.onError(error)
                }
            }

            return Disposables.create()
        }
    }
}

// MARK: - APIレスポンスモデル

struct APIResponse {
    let id: Int
    let title: String
    let description: String
    let timestamp: Date
}
