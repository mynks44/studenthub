import UIKit

class BudgetViewController: UIViewController {

    private let amountTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter Monthly Budget"
        tf.borderStyle = .roundedRect
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    private let categoryTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter Expense Category"
        tf.borderStyle = .roundedRect
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    private let showButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Show Budget", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Budget"
        view.backgroundColor = .white

        view.addSubview(amountTextField)
        view.addSubview(categoryTextField)
        view.addSubview(showButton)

        showButton.addTarget(self, action: #selector(showBudgetTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([
            amountTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            amountTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            amountTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            amountTextField.heightAnchor.constraint(equalToConstant: 44),

            categoryTextField.topAnchor.constraint(equalTo: amountTextField.bottomAnchor, constant: 16),
            categoryTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            categoryTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            categoryTextField.heightAnchor.constraint(equalToConstant: 44),

            showButton.topAnchor.constraint(equalTo: categoryTextField.bottomAnchor, constant: 20),
            showButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    @objc private func showBudgetTapped() {
        let detailVC = BudgetDetailViewController()
        detailVC.budgetAmount = amountTextField.text ?? ""
        detailVC.expenseCategory = categoryTextField.text ?? ""
        navigationController?.pushViewController(detailVC, animated: true)
    }
}
