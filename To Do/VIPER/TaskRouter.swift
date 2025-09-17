
import Foundation
import SwiftUI

protocol TaskRouterProtocol: AnyObject {
    func presentAddTask()
    func presentEditTask(_ task: TaskEntity)
}

class TaskRouter: TaskRouterProtocol {
    weak var viewController: UIViewController?
    
    func presentAddTask() {
    }
    
    func presentEditTask(_ task: TaskEntity) {
    }
}
