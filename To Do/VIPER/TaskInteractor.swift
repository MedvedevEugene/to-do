
import Foundation

protocol TaskInteractorInputProtocol: AnyObject {
    func fetchTasks()
    func addTask(_ task: TaskEntity)
    func updateTask(_ task: TaskEntity)
    func deleteTask(_ task: TaskEntity)
    func toggleTaskCompletion(_ task: TaskEntity)
    func searchTasks(with query: String)
}

protocol TaskInteractorOutputProtocol: AnyObject {
    func didFetchTasks(_ tasks: [TaskEntity])
    func didAddTask(_ task: TaskEntity)
    func didUpdateTask(_ task: TaskEntity)
    func didDeleteTask(_ task: TaskEntity)
    func didToggleTaskCompletion(_ task: TaskEntity)
    func didUpdateTaskAfterToggle(_ task: TaskEntity)
    func didSearchTasks(_ tasks: [TaskEntity])
    func didFailWithError(_ error: Error)
}

class TaskInteractor: TaskInteractorInputProtocol {
    weak var presenter: TaskInteractorOutputProtocol?
    
    private let coreDataManager = CoreDataManager.shared
    private let apiService = APIService.shared
    
    func fetchTasks() {
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let loadedTasks = self?.coreDataManager.fetchTasks() ?? []
            let taskEntities = loadedTasks.map { TaskEntity.fromTask($0) }
            
            DispatchQueue.main.async {
                self?.presenter?.didFetchTasks(taskEntities)
                
                if taskEntities.isEmpty {
                    self?.loadTasksFromAPI()
                }
            }
        }
    }
    
    func addTask(_ task: TaskEntity) {
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let task = task.toTask()
            self?.coreDataManager.saveTask(task)
            
            DispatchQueue.main.async {
                self?.presenter?.didAddTask(TaskEntity.fromTask(task))
            }
        }
    }
    
    func updateTask(_ task: TaskEntity) {
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let task = task.toTask()
            self?.coreDataManager.updateTask(task)
            
            DispatchQueue.main.async {
                self?.presenter?.didUpdateTask(TaskEntity.fromTask(task))
            }
        }
    }
    
    func deleteTask(_ task: TaskEntity) {
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let task = task.toTask()
            self?.coreDataManager.deleteTask(task)
            
            DispatchQueue.main.async {
                self?.presenter?.didDeleteTask(TaskEntity.fromTask(task))
            }
        }
    }
    
    func toggleTaskCompletion(_ task: TaskEntity) {
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            var updatedTask = task
            updatedTask.isCompleted.toggle()
            let task = updatedTask.toTask()
            self?.coreDataManager.updateTask(task)
            
            DispatchQueue.main.async {
                self?.presenter?.didUpdateTaskAfterToggle(updatedTask)
            }
        }
    }
    
    func searchTasks(with query: String) {
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let allTasks = self?.coreDataManager.fetchTasks() ?? []
            let taskEntities = allTasks.map { TaskEntity.fromTask($0) }
            
            let filteredTasks: [TaskEntity]
            if query.isEmpty {
                filteredTasks = taskEntities
            } else {
                filteredTasks = taskEntities.filter { task in
                    task.title.localizedCaseInsensitiveContains(query) ||
                    task.description.localizedCaseInsensitiveContains(query)
                }
            }
            
            DispatchQueue.main.async {
                self?.presenter?.didSearchTasks(filteredTasks)
            }
        }
    }
    
    private func loadTasksFromAPI() {
        apiService.fetchTasks { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let apiTasks):
                    let taskEntities = apiTasks.map { TaskEntity.fromTask($0) }
                    
                    DispatchQueue.global(qos: .userInitiated).async {
                        for task in apiTasks {
                            self?.coreDataManager.saveTask(task)
                        }
                    }
                    
                    self?.presenter?.didFetchTasks(taskEntities)
                case .failure(let error):
                    self?.presenter?.didFailWithError(error)
                }
            }
        }
    }
}
