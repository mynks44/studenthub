import UIKit

class ProfileViewController: UIViewController {

    private let nameTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter Name"
        tf.borderStyle = .roundedRect
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    private let programTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter Program"
        tf.borderStyle = .roundedRect
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    private let showButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Show Profile", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Profile"
        view.backgroundColor = .white

        view.addSubview(nameTextField)
        view.addSubview(programTextField)
        view.addSubview(showButton)

        showButton.addTarget(self, action: #selector(showProfileTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            nameTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            nameTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            nameTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            nameTextField.heightAnchor.constraint(equalToConstant: 44),

            programTextField.topAnchor.constraint(equalTo: nameTextField.bottomAnchor, constant: 16),
            programTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            programTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            programTextField.heightAnchor.constraint(equalToConstant: 44),

            showButton.topAnchor.constraint(equalTo: programTextField.bottomAnchor, constant: 20),
            showButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    @objc private func showProfileTapped() {
        let detailVC = ProfileDetailViewController()
        detailVC.studentName = nameTextField.text ?? ""
        detailVC.programName = programTextField.text ?? ""
        navigationController?.pushViewController(detailVC, animated: true)
    }
}
