//
//  MVVMViewController.swift
//  RxSwiftSample
//
//

import RxCocoa
import RxSwift
import UIKit

class MVVMViewController: UIViewController {
    private let disposeBag = DisposeBag()
    private let viewModel = MVVMViewModel()

    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var fetchButton: UIButton!
    @IBOutlet weak var resultLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        setupBindings()
    }

    private func setupBindings() {
        fetchButton.rx.tap
            .withLatestFrom(nameTextField.rx.text.orEmpty)
            .flatMapLatest { [weak self] name -> Observable<String> in
                guard let self = self else { return Observable.empty() }
                return self.viewModel.fetchUserData(name: name)
            }
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] text in
                self?.resultLabel.text = "結果: \(text)"
            })
            .disposed(by: disposeBag)
    }
}
