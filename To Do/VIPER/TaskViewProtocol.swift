
import Foundation

protocol TaskViewProtocol: AnyObject {
    func updateTasks(_ tasks: [TaskEntity])
    func showError(_ message: String)
    func showLoading(_ isLoading: Bool)
}
