import UIKit

class MainTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        let profileNav = UINavigationController(rootViewController: ProfileViewController())
        profileNav.tabBarItem = UITabBarItem(title: "Profile", image: UIImage(systemName: "person"), tag: 0)

        let coursesNav = UINavigationController(rootViewController: CoursesViewController())
        coursesNav.tabBarItem = UITabBarItem(title: "Courses", image: UIImage(systemName: "book"), tag: 1)

        let budgetNav = UINavigationController(rootViewController: BudgetViewController())
        budgetNav.tabBarItem = UITabBarItem(title: "Budget", image: UIImage(systemName: "dollarsign.circle"), tag: 2)

        let goalsNav = UINavigationController(rootViewController: GoalsViewController())
        goalsNav.tabBarItem = UITabBarItem(title: "Goals", image: UIImage(systemName: "flag"), tag: 3)

        viewControllers = [profileNav, coursesNav, budgetNav, goalsNav]
    }
}
