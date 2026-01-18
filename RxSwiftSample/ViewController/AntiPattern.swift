//
//  AntiSubject1.swift
//  RxSwiftSample
//
//

import Foundation
import RxSwift

/// 誤ったコード
class AntiPatternViewModel {
    // MARK: - Subjects
    private let event = PublishSubject<String>()

    /// 下記のコードを見るといろんな場所からoNextが呼ばれています。
    func tapButton() {
        event.onNext("tap")
    }

    func apiCompleted() {
        event.onNext("api")
    }

    func error(error: Error) {
        event.onError(error)
    }

}

/// 正しいコード
class CorrectViewModel {
    // MARK: - Subjects
    private let buttonTapSubject = PublishSubject<Void>()
    private let apiResultSubject = PublishSubject<Result<String, Error>>()
    private let errorSubject = PublishSubject<Error>()

    func tapButton() {
        buttonTapSubject.onNext(())
    }

    func apiCompleted(value: String) {
        apiResultSubject.onNext(.success(value))
    }

    func apiFailed(error: Error) {
        errorSubject.onNext(error)
    }
}

