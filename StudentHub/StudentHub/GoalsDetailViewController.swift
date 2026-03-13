
import UIKit

class GoalsDetailViewController: UIViewController {

    var goalTitle: String = ""
    var goalDeadline: String = ""

    private let resultLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Goal Detail"
        view.backgroundColor = .white

        view.addSubview(resultLabel)
        resultLabel.text = "Goal: \(goalTitle)\nDeadline: \(goalDeadline)"

        NSLayoutConstraint.activate([
            resultLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            resultLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            resultLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }
}
