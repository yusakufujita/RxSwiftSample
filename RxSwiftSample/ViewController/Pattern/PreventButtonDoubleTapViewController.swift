//
//  PreventButtonDoubleTapViewController.swift
//  RxSwiftSample
//
//

import RxCocoa
import RxSwift
import UIKit

class PreventButtonDoubleTapViewController: UIViewController {
    private let disposeBag = DisposeBag()

    @IBOutlet weak var button: UIButton!
    @IBOutlet weak var label: UILabel!

    private var tapCount = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        setupButton()
    }

    private func setupButton() {
        // throttleを使って連続タップを防止（1秒間隔）
        button.rx.tap
            .throttle(.seconds(1), scheduler: MainScheduler.instance)
            .subscribe(onNext: { [weak self] in
                self?.handleButtonTap()
            })
            .disposed(by: disposeBag)
    }

    private func handleButtonTap() {
        tapCount += 1
        label.text = "タップ回数: \(tapCount)"
        print("✅ ボタンがタップされました（\(tapCount)回目）")

        // 視覚的なフィードバック
        UIView.animate(
            withDuration: 0.1,
            animations: {
                self.button.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            }
        ) { _ in
            UIView.animate(withDuration: 0.1) {
                self.button.transform = .identity
            }
        }
    }
}
