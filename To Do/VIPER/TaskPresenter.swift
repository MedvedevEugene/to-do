
import Foundation

protocol TaskPresenterProtocol: AnyObject {
    var view: TaskViewProtocol? { get set }
    var interactor: TaskInteractorInputProtocol? { get set }
    var router: TaskRouterProtocol? { get set }
    
    func viewDidLoad()
    func didTapAddTask()
    func didTapEditTask(_ task: TaskEntity)
    func didTapDeleteTask(_ task: TaskEntity)
    func didToggleTaskCompletion(_ task: TaskEntity)
    func didSearchTasks(with query: String)
    func didAddTask(title: String, description: String, date: Date)
    func didUpdateTask(_ task: TaskEntity, title: String, description: String, date: Date, isCompleted: Bool)
}

class TaskPresenter: TaskPresenterProtocol, TaskInteractorOutputProtocol {
    weak var view: TaskViewProtocol?
    var interactor: TaskInteractorInputProtocol?
    var router: TaskRouterProtocol?
    
    private var tasks: [TaskEntity] = []
    private var filteredTasks: [TaskEntity] = []
    private var searchQuery: String = ""
    
    func viewDidLoad() {
        interactor?.fetchTasks()
    }
    
    func didTapAddTask() {
        router?.presentAddTask()
    }
    
    func didTapEditTask(_ task: TaskEntity) {
        router?.presentEditTask(task)
    }
    
    func didTapDeleteTask(_ task: TaskEntity) {
        interactor?.deleteTask(task)
    }
    
    func didSearchTasks(with query: String) {
        searchQuery = query
        if query.isEmpty {
            filteredTasks = tasks
        } else {
            filteredTasks = tasks.filter { task in
                task.title.localizedCaseInsensitiveContains(query) ||
                task.description.localizedCaseInsensitiveContains(query)
            }
        }
        view?.updateTasks(filteredTasks)
    }
    
    func didAddTask(title: String, description: String, date: Date) {
        let task = TaskEntity(title: title, description: description, date: date)
        interactor?.addTask(task)
    }
    
    func didUpdateTask(_ task: TaskEntity, title: String, description: String, date: Date, isCompleted: Bool) {
        var updatedTask = task
        updatedTask.title = title
        updatedTask.description = description
        updatedTask.date = date
        updatedTask.isCompleted = isCompleted
        interactor?.updateTask(updatedTask)
    }
    
    func didFetchTasks(_ tasks: [TaskEntity]) {
        self.tasks = tasks
        if searchQuery.isEmpty {
            filteredTasks = tasks
        } else {
            filteredTasks = tasks.filter { task in
                task.title.localizedCaseInsensitiveContains(searchQuery) ||
                task.description.localizedCaseInsensitiveContains(searchQuery)
            }
        }
        view?.updateTasks(filteredTasks)
    }
    
    func didAddTask(_ task: TaskEntity) {
        tasks.append(task)
        if searchQuery.isEmpty || task.title.localizedCaseInsensitiveContains(searchQuery) || task.description.localizedCaseInsensitiveContains(searchQuery) {
            filteredTasks.append(task)
        }
        view?.updateTasks(filteredTasks)
    }
    
    func didUpdateTask(_ task: TaskEntity) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index] = task
        }
        
        if let filteredIndex = filteredTasks.firstIndex(where: { $0.id == task.id }) {
            if searchQuery.isEmpty || task.title.localizedCaseInsensitiveContains(searchQuery) || task.description.localizedCaseInsensitiveContains(searchQuery) {
                filteredTasks[filteredIndex] = task
            } else {
                filteredTasks.remove(at: filteredIndex)
            }
        } else if searchQuery.isEmpty || task.title.localizedCaseInsensitiveContains(searchQuery) || task.description.localizedCaseInsensitiveContains(searchQuery) {
            filteredTasks.append(task)
        }
        
        view?.updateTasks(filteredTasks)
    }
    
    func didDeleteTask(_ task: TaskEntity) {
        tasks.removeAll { $0.id == task.id }
        filteredTasks.removeAll { $0.id == task.id }
        view?.updateTasks(filteredTasks)
    }
    
    func didToggleTaskCompletion(_ task: TaskEntity) {
        interactor?.toggleTaskCompletion(task)
    }
    
    func didSearchTasks(_ tasks: [TaskEntity]) {
        filteredTasks = tasks
        view?.updateTasks(filteredTasks)
    }
    
    func didFailWithError(_ error: Error) {
        view?.showError(error.localizedDescription)
    }
    
    func didUpdateTaskAfterToggle(_ task: TaskEntity) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index] = task
        }
        
        if let filteredIndex = filteredTasks.firstIndex(where: { $0.id == task.id }) {
            filteredTasks[filteredIndex] = task
        }
        
        view?.updateTasks(filteredTasks)
    }
}
