
import Testing
@testable import To_Do

struct To_DoTests {
    
    @Test func testTaskInitialization() async throws {
        let task = Task(
            title: "Test Task",
            description: "Test Description",
            isCompleted: false,
            date: Date()
        )
        
        #expect(task.title == "Test Task")
        #expect(task.description == "Test Description")
        #expect(task.isCompleted == false)
        #expect(task.id != UUID())
    }
    
    @Test func testTaskViewModelFiltering() async throws {
        let viewModel = TaskViewModel()
        
        let task1 = Task(title: "First Task", description: "Description 1")
        let task2 = Task(title: "Second Task", description: "Description 2")
        let task3 = Task(title: "Third Task", description: "Another description")
        
        viewModel.tasks = [task1, task2, task3]
        
        viewModel.searchText = ""
        #expect(viewModel.filteredTasks.count == 3)
        
        viewModel.searchText = "First"
        #expect(viewModel.filteredTasks.count == 1)
        #expect(viewModel.filteredTasks.first?.title == "First Task")
        
        viewModel.searchText = "Another"
        #expect(viewModel.filteredTasks.count == 1)
        #expect(viewModel.filteredTasks.first?.title == "Third Task")
        
        viewModel.searchText = "SECOND"
        #expect(viewModel.filteredTasks.count == 1)
        #expect(viewModel.filteredTasks.first?.title == "Second Task")
    }
    
    @Test func testTaskViewModelCounts() async throws {
        let viewModel = TaskViewModel()
        
        let completedTask = Task(title: "Completed", description: "Done", isCompleted: true)
        let uncompletedTask1 = Task(title: "Uncompleted 1", description: "Not done", isCompleted: false)
        let uncompletedTask2 = Task(title: "Uncompleted 2", description: "Not done", isCompleted: false)
        
        viewModel.tasks = [completedTask, uncompletedTask1, uncompletedTask2]
        
        #expect(viewModel.completedTasksCount == 1)
        #expect(viewModel.uncompletedTasksCount == 2)
        #expect(viewModel.totalTasksCount == 3)
    }
    
    @Test func testTaskViewModelTaskOperations() async throws {
        let viewModel = TaskViewModel()
        let initialCount = viewModel.tasks.count
        
        let newTask = Task(title: "New Task", description: "New Description")
        viewModel.addTask(newTask)
        
        #expect(viewModel.tasks.count == initialCount + 1)
        #expect(viewModel.tasks.contains { $0.id == newTask.id })
        
        var updatedTask = newTask
        updatedTask.title = "Updated Task"
        viewModel.updateTask(updatedTask)
        
        let updatedTaskInList = viewModel.tasks.first { $0.id == newTask.id }
        #expect(updatedTaskInList?.title == "Updated Task")
        
        viewModel.deleteTask(updatedTask)
        #expect(viewModel.tasks.count == initialCount)
        #expect(!viewModel.tasks.contains { $0.id == newTask.id })
    }
    
    @Test func testTaskViewModelToggleCompletion() async throws {
        let viewModel = TaskViewModel()
        let task = Task(title: "Test Task", description: "Test", isCompleted: false)
        
        viewModel.tasks = [task]
        
        #expect(viewModel.tasks.first?.isCompleted == false)
        
        viewModel.toggleTaskCompletion(task)
        
        #expect(viewModel.tasks.first?.isCompleted == true)
    }
    
    @Test func testAPIServiceErrorHandling() async throws {
        let apiService = APIService.shared
        
        let result = await withCheckedContinuation { continuation in
            apiService.fetchTasks { result in
                continuation.resume(returning: result)
            }
        }
        
        switch result {
        case .success(let tasks):
            #expect(!tasks.isEmpty)
        case .failure(let error):
            #expect(error is APIError || error is DecodingError || error is URLError)
        }
    }
    
    @Test func testSampleTasksNotEmpty() async throws {
        #expect(!Task.sampleTasks.isEmpty)
        #expect(Task.sampleTasks.count > 0)
        
        for task in Task.sampleTasks {
            #expect(!task.title.isEmpty)
            #expect(!task.description.isEmpty)
        }
    }
}
