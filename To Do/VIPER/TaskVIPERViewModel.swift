
import Foundation
import SwiftUI

class TaskVIPERViewModel: ObservableObject, TaskViewProtocol {
    @Published var tasks: [TaskEntity] = []
    @Published var searchText: String = ""
    @Published var showingAddTask = false
    @Published var editingTask: TaskEntity?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private var presenter: TaskPresenterProtocol?
    
    init() {
        setupVIPER()
    }
    
    private func setupVIPER() {
        let interactor = TaskInteractor()
        let presenter = TaskPresenter()
        let router = TaskRouter()
        
        presenter.view = self
        presenter.interactor = interactor
        presenter.router = router
        
        interactor.presenter = presenter
        router.viewController = nil // Would be set by the view controller
        
        self.presenter = presenter
        
        presenter.viewDidLoad()
    }
    
    var filteredTasks: [TaskEntity] {
        return tasks
    }
    
    var completedTasksCount: Int {
        tasks.filter { $0.isCompleted }.count
    }
    
    var uncompletedTasksCount: Int {
        tasks.filter { !$0.isCompleted }.count
    }
    
    var totalTasksCount: Int {
        tasks.count
    }
    
    func addTask(_ task: TaskEntity) {
        presenter?.didAddTask(title: task.title, description: task.description, date: task.date)
    }
    
    func updateTask(_ task: TaskEntity) {
        presenter?.didUpdateTask(task, title: task.title, description: task.description, date: task.date, isCompleted: task.isCompleted)
    }
    
    func deleteTask(_ task: TaskEntity) {
        presenter?.didTapDeleteTask(task)
    }
    
    func toggleTaskCompletion(_ task: TaskEntity) {
        presenter?.didToggleTaskCompletion(task)
    }
    
    func startEditing(_ task: TaskEntity) {
        editingTask = task
    }
    
    func stopEditing() {
        editingTask = nil
    }
    
    func searchTasks() {
        presenter?.didSearchTasks(with: searchText)
    }
    
    func showAddTask() {
        showingAddTask = true
    }
    
    
    func updateTasks(_ tasks: [TaskEntity]) {
        DispatchQueue.main.async {
            self.tasks = tasks
        }
    }
    
    func showError(_ message: String) {
        DispatchQueue.main.async {
            self.errorMessage = message
        }
    }
    
    func showLoading(_ isLoading: Bool) {
        DispatchQueue.main.async {
            self.isLoading = isLoading
        }
    }
}
