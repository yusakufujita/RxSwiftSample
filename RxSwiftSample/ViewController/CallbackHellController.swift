//
//  ViewController.swift
//  RxSwiftSample
//
//

import UIKit
import RxSwift

class CallbackHellController: UIViewController {

  // MARK: - IBOutlets
  @IBOutlet weak var executeButton: UIButton!
  @IBOutlet weak var loadingIndicator: UIActivityIndicatorView!
  @IBOutlet weak var resultLabel: UILabel!
  @IBOutlet weak var logTextView: UITextView!

  // MARK: - Lifecycle
  override func viewDidLoad() {
    super.viewDidLoad()
    setupUI()
  }

  // MARK: - Setup
  private func setupUI() {
    logTextView.isEditable = false
    resultLabel.text = "結果: 未実行"
    logTextView.text = "ログがここに表示されます...\n\nボタンをタップしてコールバック地獄を体験してください。"
  }

  // MARK: - Actions
  @IBAction func executeButtonTapped(_ sender: UIButton) {
    executeButton.isEnabled = false
    loadingIndicator.startAnimating()
    resultLabel.text = "結果: 処理中..."
    logTextView.text = ""

    // コールバック地獄のサンプル実行
    executeCallbackHell()
  }

  // MARK: - Callback Hell Example
  /// コールバック地獄の典型的な例
  /// 複数の非同期処理を順次実行する必要がある場合、ネストが深くなり可読性が低下する
  private func executeCallbackHell() {
    addLog("🚀 処理を開始します...")

    // ステップ1: ユーザー認証
    authenticateUser { [weak self] success, userId in
      guard let self = self else { return }

      if success, let userId = userId {
        self.addLog("✅ ステップ1完了: ユーザー認証成功 (ID: \(userId))")

        // ステップ2: ユーザー情報取得
        self.fetchUserInfo(userId: userId) { [weak self] success, userInfo in
          guard let self = self else { return }

          if success, let userInfo = userInfo {
            self.addLog("✅ ステップ2完了: ユーザー情報取得成功 (\(userInfo.name))")

            // ステップ3: データ取得
            self.fetchData(userId: userId) { [weak self] success, data in
              guard let self = self else { return }

              if success, let data = data {
                self.addLog("✅ ステップ3完了: データ取得成功 (\(data.count)件)")

                // ステップ4: データ処理
                self.processData(data: data) { [weak self] success, processedData in
                  guard let self = self else { return }

                  if success, let processedData = processedData {
                    self.addLog("✅ ステップ4完了: データ処理成功")

                    // ステップ5: UI更新
                    self.updateUI(userInfo: userInfo, data: processedData) { [weak self] success in
                      guard let self = self else { return }

                      if success {
                        self.addLog("✅ ステップ5完了: UI更新成功")
                        self.addLog("\n🎉 すべての処理が完了しました！")
                        self.resultLabel.text =
                          "結果: 成功 - \(userInfo.name)さんのデータ(\(processedData.count)件)を表示しました"
                      } else {
                        self.addLog("❌ ステップ5失敗: UI更新に失敗しました")
                        self.resultLabel.text = "結果: 失敗 - UI更新エラー"
                      }

                      self.finishProcessing()
                    }
                  } else {
                    self.addLog("❌ ステップ4失敗: データ処理に失敗しました")
                    self.resultLabel.text = "結果: 失敗 - データ処理エラー"
                    self.finishProcessing()
                  }
                }
              } else {
                self.addLog("❌ ステップ3失敗: データ取得に失敗しました")
                self.resultLabel.text = "結果: 失敗 - データ取得エラー"
                self.finishProcessing()
              }
            }
          } else {
            self.addLog("❌ ステップ2失敗: ユーザー情報取得に失敗しました")
            self.resultLabel.text = "結果: 失敗 - ユーザー情報取得エラー"
            self.finishProcessing()
          }
        }
      } else {
        self.addLog("❌ ステップ1失敗: ユーザー認証に失敗しました")
        self.resultLabel.text = "結果: 失敗 - 認証エラー"
        self.finishProcessing()
      }
    }
  }

  // MARK: - Simulated Async Operations

  /// ユーザー認証のシミュレーション
  private func authenticateUser(completion: @escaping (Bool, String?) -> Void) {
    DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
      // シミュレーション: 80%の確率で成功
      let success = Int.random(in: 1...10) <= 8
      let userId = success ? "user_\(Int.random(in: 1000...9999))" : nil
      completion(success, userId)
    }
  }

  /// ユーザー情報取得のシミュレーション
  private func fetchUserInfo(userId: String, completion: @escaping (Bool, UserInfo?) -> Void) {
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
      let success = Int.random(in: 1...10) <= 8
      let userInfo = success ? UserInfo(name: "山田太郎", email: "yamada@example.com") : nil
      completion(success, userInfo)
    }
  }

  /// データ取得のシミュレーション
  private func fetchData(userId: String, completion: @escaping (Bool, [String]?) -> Void) {
    DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
      let success = Int.random(in: 1...10) <= 8
      let data = success ? ["データ1", "データ2", "データ3", "データ4", "データ5"] : nil
      completion(success, data)
    }
  }

  /// データ処理のシミュレーション
  private func processData(data: [String], completion: @escaping (Bool, [String]?) -> Void) {
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
      let success = Int.random(in: 1...10) <= 8
      let processedData = success ? data.map { "処理済み: \($0)" } : nil
      completion(success, processedData)
    }
  }

  /// UI更新のシミュレーション
  private func updateUI(userInfo: UserInfo, data: [String], completion: @escaping (Bool) -> Void) {
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
      let success = Int.random(in: 1...10) <= 9
      completion(success)
    }
  }

  // MARK: - Helper Methods

  private func addLog(_ message: String) {
    DispatchQueue.main.async { [weak self] in
      guard let self = self else { return }
      let timestamp = DateFormatter.localizedString(
        from: Date(), dateStyle: .none, timeStyle: .medium)
      let logMessage = "[\(timestamp)] \(message)\n"
      self.logTextView.text += logMessage

      // 自動スクロール
      let bottom = NSRange(location: self.logTextView.text.count - 1, length: 1)
      self.logTextView.scrollRangeToVisible(bottom)
    }
  }

  private func finishProcessing() {
    DispatchQueue.main.async { [weak self] in
      guard let self = self else { return }
      self.loadingIndicator.stopAnimating()
      self.executeButton.isEnabled = true
    }
  }
}

// MARK: - Data Models
struct UserInfo {
  let name: String
  let email: String
}
