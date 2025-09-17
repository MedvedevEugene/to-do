
import Foundation

struct TaskEntity: Identifiable {
    let id: UUID
    var title: String
    var description: String
    var isCompleted: Bool
    var date: Date
    
    init(id: UUID = UUID(), title: String, description: String, isCompleted: Bool = false, date: Date = Date()) {
        self.id = id
        self.title = title
        self.description = description
        self.isCompleted = isCompleted
        self.date = date
    }
}

extension TaskEntity {
    func toTask() -> Task {
        return Task(
            id: self.id,
            title: self.title,
            description: self.description,
            isCompleted: self.isCompleted,
            date: self.date
        )
    }
    
    static func fromTask(_ task: Task) -> TaskEntity {
        return TaskEntity(
            id: task.id,
            title: task.title,
            description: task.description,
            isCompleted: task.isCompleted,
            date: task.date
        )
    }
}
