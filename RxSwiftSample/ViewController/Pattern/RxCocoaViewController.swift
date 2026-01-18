//
//  RxCocoaViewController.swift
//  RxSwiftSample
//
//

import RxCocoa
import RxSwift
import UIKit

class RxCocoaViewController: UIViewController {
  private let disposeBag = DisposeBag()

  @IBOutlet weak var nameTextField: UITextField!
  @IBOutlet weak var displayLabel: UILabel!
  @IBOutlet weak var tapButton: UIButton!
  @IBOutlet weak var countLabel: UILabel!

  private var tapCount = 0

  override func viewDidLoad() {
    super.viewDidLoad()
    setupBindings()
  }

  private func setupBindings() {
    nameTextField.rx.text
      .orEmpty
      .map { "入力: \($0)" }
      .bind(to: displayLabel.rx.text)
      .disposed(by: disposeBag)

    tapButton.rx.tap
      .subscribe(onNext: { [weak self] in
        self?.tapCount += 1
        self?.countLabel.text = "タップ回数: \(self?.tapCount ?? 0)"
      })
      .disposed(by: disposeBag)
  }
}
