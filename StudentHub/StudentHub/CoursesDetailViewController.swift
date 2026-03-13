import UIKit

class CoursesDetailViewController: UIViewController {

    var courseName: String = ""
    var gradeValue: String = ""

    private let resultLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Course Detail"
        view.backgroundColor = .white

        view.addSubview(resultLabel)
        resultLabel.text = "Course: \(courseName)\nExpected Grade: \(gradeValue)"

        NSLayoutConstraint.activate([
            resultLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            resultLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            resultLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }
}
