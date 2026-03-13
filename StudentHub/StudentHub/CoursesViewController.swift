import UIKit

class CoursesViewController: UIViewController {

    private let courseTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter Course Name"
        tf.borderStyle = .roundedRect
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    private let gradeTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter Expected Grade"
        tf.borderStyle = .roundedRect
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    private let showButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Show Course", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Courses"
        view.backgroundColor = .white

        view.addSubview(courseTextField)
        view.addSubview(gradeTextField)
        view.addSubview(showButton)

        showButton.addTarget(self, action: #selector(showCourseTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            courseTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            courseTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            courseTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            courseTextField.heightAnchor.constraint(equalToConstant: 44),

            gradeTextField.topAnchor.constraint(equalTo: courseTextField.bottomAnchor, constant: 16),
            gradeTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            gradeTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            gradeTextField.heightAnchor.constraint(equalToConstant: 44),

            showButton.topAnchor.constraint(equalTo: gradeTextField.bottomAnchor, constant: 20),
            showButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    @objc private func showCourseTapped() {
        let detailVC = CoursesDetailViewController()
        detailVC.courseName = courseTextField.text ?? ""
        detailVC.gradeValue = gradeTextField.text ?? ""
        navigationController?.pushViewController(detailVC, animated: true)
    }
}
