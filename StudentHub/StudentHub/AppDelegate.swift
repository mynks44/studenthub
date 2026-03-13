
import UIKit
import FacebookCore

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        ApplicationDelegate.shared.application(
            application,
            didFinishLaunchingWithOptions: launchOptions
        )

        window = UIWindow(frame: UIScreen.main.bounds)
        let loginVC = LoginViewController()
        let nav = UINavigationController(rootViewController: loginVC)

        window?.rootViewController = nav
        window?.makeKeyAndVisible()

        return true
    }
}
