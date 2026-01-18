//
//  RxSwiftViewController.swift
//  RxSwiftSample
//
//

import UIKit
import RxSwift
import RxCocoa

class RxSwiftViewController: UIViewController {


    @IBOutlet weak var executeButton: UIButton!
    @IBOutlet weak var loadingIndicator: UIActivityIndicatorView!
    @IBOutlet weak var resultLabel: UILabel!
    @IBOutlet weak var logTextView: UITextView!

    private let disposeBag = DisposeBag()
    private let logSubject = BehaviorSubject<String>(value: "")


    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBindings()
    }

    private func setupUI() {
        logTextView.isEditable = false
        resultLabel.text = "結果: 未実行"
        logTextView.text = "ログがここに表示されます...\n\nボタンをタップしてRxSwiftの実装を体験してください。"
    }

    private func setupBindings() {
        logSubject
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] logText in
                self?.logTextView.text = logText
                // 自動スクロール
                if !logText.isEmpty {
                    let bottom = NSRange(location: logText.count - 1, length: 1)
                    self?.logTextView.scrollRangeToVisible(bottom)
                }
            })
            .disposed(by: disposeBag)

        executeButton.rx.tap
            .flatMapLatest { [weak self] _ -> Observable<Void> in
                guard let self = self else { return Observable.empty()}

                self.executeButton.isEnabled = false
                self.loadingIndicator.startAnimating()
                self.resultLabel.text = "結果: 処理中"
                self.logSubject.onNext("")

                return self.executeRxSwiftFlow()
                    .do(onCompleted: { [weak self] in
                        self?.finishProcessing()
                    })
            }
            .subscribe()
            .disposed(by: disposeBag)
    }

    private func executeRxSwiftFlow() -> Observable<Void> {
        addLog("処理を開始します。")

        return authenticateUserRx()
            .flatMap { [weak self] userId -> Observable<UserInfo> in
                guard let self = self else { return Observable.error(NSError(domain: "RxSwiftViewController", code: -1)) }
                self.addLog("✅ ステップ1完了: ユーザー認証成功 (ID: \(userId))")
                return self.fetchUserInfoRx(userId: userId)
                    .do(onNext: { [weak self] userInfo in
                        self?.addLog("✅ ステップ2完了: ユーザー情報取得成功 (\(userInfo.name))")
                    })
            }
            .flatMap { [weak self] userInfo -> Observable<(UserInfo, [String])> in
                guard let self = self else { return Observable.error(NSError(domain: "RxSwiftViewController", code: -1)) }
                return self.authenticateUserRx()
                    .flatMap { userId -> Observable<[String]> in
                        return self.fetchDataRx(userId: userId)
                            .do(onNext: { [weak self] data in
                                self?.addLog("✅ ステップ3完了: データ取得成功 (\(data.count)件)")
                            })
                    }
                    .map { data in (userInfo, data) }
            }
            .flatMap { [weak self] userInfo, data -> Observable<(UserInfo, [String])> in
                guard let self = self else { return Observable.error(NSError(domain: "RxSwiftViewController", code: -1)) }

                return self.processDataRx(data: data)
                    .do(onNext: { [weak self] _ in
                        self?.addLog("✅ ステップ4完了: データ処理成功")
                    })
                    .map { processedData in (userInfo, processedData) }
            }
            .flatMap { [weak self] userInfo, processedData -> Observable<Void> in
                guard let self = self else { return Observable.error(NSError(domain: "RxSwiftViewController", code: -1)) }

                return self.updateUIRx(userInfo: userInfo, data: processedData)
                    .do(onNext: { [weak self] _ in
                        self?.addLog("✅ ステップ5完了: UI更新成功")
                        self?.addLog("\n🎉 すべての処理が完了しました！")
                        self?.resultLabel.text = "結果: 成功 - \(userInfo.name)さんのデータ(\(processedData.count)件)を表示しました"
                    })
                    .map { _ in () }
            }
            .catch { [weak self] error -> Observable<Void> in
                self?.handleError(error)
                return Observable.empty()
            }

    }

    /// ユーザー認証のシミュレーション（RxSwift版）
    private func authenticateUserRx() -> Observable<String> {
        return Observable<String>.create { observer in
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                // シミュレーション: 80%の確率で成功
                let success = Int.random(in: 1...10) <= 8
                if success {
                    let userId = "user_\(Int.random(in: 1000...9999))"
                    observer.onNext(userId)
                    observer.onCompleted()
                } else {
                    observer.onError(NSError(domain: "AuthError", code: 401, userInfo: [NSLocalizedDescriptionKey: "認証エラー"]))
                }
            }
            return Disposables.create()
        }
    }

    /// ユーザー情報取得のシュミレーション(RxSwift版)
    private func fetchUserInfoRx(userId: String) -> Observable<UserInfo> {
        return Observable<UserInfo>.create { observer in
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                let success = Int.random(in: 1...10) <= 8
                if success {
                    let userInfo = UserInfo(name: "山田太郎", email: "yamada@example.com")
                    observer.onNext(userInfo)
                    observer.onCompleted()
                } else {
                    observer.onError(NSError(domain: "FetchError", code: 404, userInfo: [NSLocalizedDescriptionKey: "ユーザー情報取得エラー"]))
                }
            }
            return Disposables.create()
        }
    }

    /// データ取得のシミュレーション(RxSwift版)
    private func fetchDataRx(userId: String) -> Observable<[String]> {
        return Observable<[String]>.create { observer in
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                let success = Int.random(in: 1...10) <= 8
                if success {
                    let data = ["データ1", "データ2", "データ3", "データ4", "データ5"]
                    observer.onNext(data)
                    observer.onCompleted()
                } else {
                    observer.onError(NSError(domain: "FetchError", code: 500, userInfo: [NSLocalizedDescriptionKey: "データ取得エラー"]))
                }
            }
            return Disposables.create()
        }
    }

    /// データ処理のシミュレーション(RxSwift版)
    private func processDataRx(data: [String]) -> Observable<[String]> {
        return Observable<[String]>.create { observer in
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
                let success = Int.random(in: 1...10) <= 8
                if success {
                    let processedData = data.map { "処理済み: \($0)" }
                    observer.onNext(processedData)
                    observer.onCompleted()
                } else {
                    observer.onError(NSError(domain: "ProcessError", code: 500, userInfo: [NSLocalizedDescriptionKey: "データ処理エラー"]))
                }
            }
            return Disposables.create()
        }

    }

    /// UI更新のシミュレーション(RxSwift版)
    private func updateUIRx(userInfo: UserInfo, data: [String]) -> Observable<Bool> {
        return Observable<Bool>.create { observer in
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                let success = Int.random(in: 1...10) <= 9
                observer.onNext(success)
                observer.onCompleted()
            }
            return Disposables.create()
        }
    }

    private func addLog(_ message: String) {
        let timestamp = DateFormatter.localizedString(from: Date(), dateStyle: .none, timeStyle: .medium)
        let logMessage = "[\(timestamp)] \(message)\n"

        // 現在のログを取得して追加
        if let currentLog = try? logSubject.value() {
            logSubject.onNext(currentLog + logMessage)
        } else {
            logSubject.onNext(logMessage)
        }
    }

    private func handleError(_ error: Error) {
        let errorMessage: String
        if let nsError = error as NSError? {
            errorMessage = nsError.localizedDescription
        } else {
            errorMessage = error.localizedDescription
        }
        addLog("❌ エラーが発生しました: \(errorMessage)")
        resultLabel.text = "結果: 失敗 - \(errorMessage)"
        finishProcessing()
    }

    private func finishProcessing() {
        loadingIndicator.stopAnimating()
        executeButton.isEnabled = true
    }
}

