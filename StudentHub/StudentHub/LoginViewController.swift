import UIKit
import FacebookLogin
import FacebookCore

class LoginViewController: UIViewController {

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "StudentHub Login"
        label.font = .boldSystemFont(ofSize: 28)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Login with Facebook", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "Login"

        view.addSubview(titleLabel)
        view.addSubview(loginButton)

        loginButton.addTarget(self, action: #selector(facebookLoginTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -50),

            loginButton.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 24),
            loginButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loginButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }

    @objc private func facebookLoginTapped() {
        let manager = LoginManager()

        manager.logIn(permissions: ["public_profile"], from: self) { result, error in            if let error = error {
                self.showAlert(title: "Login Error", message: error.localizedDescription)
                return
            }

            guard let result = result else {
                self.showAlert(title: "Login Failed", message: "No login result returned.")
                return
            }

            if result.isCancelled {
                self.showAlert(title: "Cancelled", message: "Facebook login was cancelled.")
                return
            }

            self.goToMainTabs()
        }
    }

    private func goToMainTabs() {
        let tabBarController = MainTabBarController()
        tabBarController.modalPresentationStyle = .fullScreen
        present(tabBarController, animated: true)
    }

    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
