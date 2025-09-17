
import Foundation
import SwiftUI

class TaskViewModel: ObservableObject {
    @Published var tasks: [Task] = []
    @Published var searchText: String = ""
    @Published var showingAddTask = false
    @Published var editingTask: Task?
    @Published var isLoading = false
    
    private let coreDataManager = CoreDataManager.shared
    private let apiService = APIService.shared
    
    init() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.loadTasks()
        }
    }
    
    var filteredTasks: [Task] {
        if searchText.isEmpty {
            return tasks
        } else {
            return tasks.filter { task in
                task.title.localizedCaseInsensitiveContains(searchText) ||
                task.description.localizedCaseInsensitiveContains(searchText)
            }
        }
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
    
    func addTask(_ task: Task) {
        DispatchQueue.main.async {
            self.tasks.append(task)
        }
    }
    
    func updateTask(_ task: Task) {
        DispatchQueue.main.async {
            if let index = self.tasks.firstIndex(where: { $0.id == task.id }) {
                self.tasks[index] = task
            }
        }
    }
    
    func deleteTask(_ task: Task) {
        DispatchQueue.main.async {
            self.tasks.removeAll { $0.id == task.id }
        }
    }
    
    func toggleTaskCompletion(_ task: Task) {
        DispatchQueue.main.async {
            if let index = self.tasks.firstIndex(where: { $0.id == task.id }) {
                self.tasks[index].isCompleted.toggle()
            }
        }
    }
    
    func startEditing(_ task: Task) {
        editingTask = task
    }
    
    func stopEditing() {
        editingTask = nil
    }
    
    private func loadTasks() {
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            DispatchQueue.main.async {
                self?.loadTasksFromAPI()
            }
        }
    }
    
    private func loadTasksFromAPI() {
        DispatchQueue.main.async {
            self.isLoading = true
        }
        
        apiService.fetchTasks { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                switch result {
                case .success(let apiTasks):
                    self?.tasks = apiTasks
                case .failure(let error):
                    print("API Error: \(error)")
                    self?.tasks = Task.sampleTasks
                }
            }
        }
    }
}
