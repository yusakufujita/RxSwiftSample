//
//  SceneDelegate.swift
//  RxSwiftSample
//
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    enum ViewControllerType {
        case callbackHell
        case RxSwift
        case hotAndCold
        case event
        case publishSubject
        case behaviorSubject
        case replaySubject
        case of
        case map
        case flatMap
        case filter
        case compactMap
        case withLatestFrom
        case distinctUntilChanged
        case preventButtonDoubleTap
        case apiLoading
        case error
        case MVVM
        case RxCocoa
    }

    private let currentViewController: ViewControllerType = .apiLoading

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }


        // ウィンドウを作成
        window = UIWindow(windowScene: windowScene)

        // 選択されたViewControllerを設定
        window?.rootViewController = createViewController(for: currentViewController)
        window?.makeKeyAndVisible()
    }

    private func createViewController(for type: ViewControllerType) -> UIViewController {
        switch type {
        case .hotAndCold:
            return HotAndColdViewController()
        case .RxSwift:
            let storyboard = UIStoryboard(name: "RxSwiftMain", bundle: nil)
            return storyboard.instantiateInitialViewController() ?? RxSwiftViewController()
        case .callbackHell:
            return CallbackHellController()
        case .event:
            return EventViewController()
        case .publishSubject:
            return PublishSubjectViewController()
        case .behaviorSubject:
            return BehaviorSubjectViewController()
        case .replaySubject:
            return ReplaySubjectViewController()
        case .of:
            return OfViewController()
        case .map:
            return MapViewController()
        case .flatMap:
            return FlatMapViewController()
        case .filter:
            return FilterViewController()
        case .compactMap:
            return CompactMapViewController()
        case .withLatestFrom:
            return WithLatestFromViewController()
        case .distinctUntilChanged:
            return DistinctUntilChangedViewController()
        case .preventButtonDoubleTap:
            let storyboard = UIStoryboard(name: "PreventButtonDoubleTap", bundle: nil)
            return storyboard.instantiateInitialViewController() ?? PreventButtonDoubleTapViewController()
        case .apiLoading:
            let storyboard = UIStoryboard(name: "APILoading", bundle: nil)
            return storyboard.instantiateInitialViewController() ?? APILoadingViewController()
        case .error:
            let storyboard = UIStoryboard(name: "Error", bundle: nil)
            return storyboard.instantiateInitialViewController() ?? ErrorViewController()
        case .MVVM:
            let storyboard = UIStoryboard(name: "MVVM", bundle: nil)
            return storyboard.instantiateInitialViewController() ?? MVVMViewController()
        case .RxCocoa:
            let storyboard = UIStoryboard(name: "RxCocoa", bundle: nil)
            return storyboard.instantiateInitialViewController() ?? RxCocoaViewController()
        default:
            return EventViewController()
        }
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }


}

