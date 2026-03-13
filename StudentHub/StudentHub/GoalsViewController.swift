
import UIKit

class GoalsViewController: UIViewController {

    private let goalTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter Goal Title"
        tf.borderStyle = .roundedRect
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    private let deadlineTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter Deadline"
        tf.borderStyle = .roundedRect
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    private let showButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Show Goal", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Goals"
        view.backgroundColor = .white

        view.addSubview(goalTextField)
        view.addSubview(deadlineTextField)
        view.addSubview(showButton)

        showButton.addTarget(self, action: #selector(showGoalTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            goalTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            goalTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            goalTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            goalTextField.heightAnchor.constraint(equalToConstant: 44),

            deadlineTextField.topAnchor.constraint(equalTo: goalTextField.bottomAnchor, constant: 16),
            deadlineTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            deadlineTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            deadlineTextField.heightAnchor.constraint(equalToConstant: 44),

            showButton.topAnchor.constraint(equalTo: deadlineTextField.bottomAnchor, constant: 20),
            showButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    @objc private func showGoalTapped() {
        let detailVC = GoalsDetailViewController()
        detailVC.goalTitle = goalTextField.text ?? ""
        detailVC.goalDeadline = deadlineTextField.text ?? ""
        navigationController?.pushViewController(detailVC, animated: true)
    }
}
