import UIKit

class ProfileDetailViewController: UIViewController {

    var studentName: String = ""
    var programName: String = ""

    private let resultLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Profile Detail"
        view.backgroundColor = .white

        view.addSubview(resultLabel)
        resultLabel.text = "Student Name: \(studentName)\nProgram: \(programName)"

        NSLayoutConstraint.activate([
            resultLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            resultLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            resultLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }
}
