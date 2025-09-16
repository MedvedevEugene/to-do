//
//  Task.swift
//  To Do
//
//  Created by Евгений Медведев on 16.09.2025.
//

import Foundation

struct Task: Identifiable, Codable {
    let id = UUID()
    var title: String
    var description: String
    var isCompleted: Bool
    var date: Date
    
    init(title: String, description: String, isCompleted: Bool = false, date: Date = Date()) {
        self.title = title
        self.description = description
        self.isCompleted = isCompleted
        self.date = date
    }
}

extension Task {
    static let sampleTasks = [
        Task(
            title: "Почитать книгу",
            description: "Составить список необходимых продуктов для ужина. Не забыть проверить, что уже есть в холодильнике.",
            isCompleted: true,
            date: Calendar.current.date(byAdding: .day, value: 7, to: Date()) ?? Date()
        ),
        Task(
            title: "Уборка в квартире",
            description: "Провести генеральную уборку в квартире",
            isCompleted: false,
            date: Calendar.current.date(byAdding: .day, value: -5, to: Date()) ?? Date()
        ),
        Task(
            title: "Заняться спортом",
            description: "Сходить в спортзал или сделать тренировку дома. Не забыть про разминку и растяжку!",
            isCompleted: false,
            date: Calendar.current.date(byAdding: .day, value: -5, to: Date()) ?? Date()
        ),
        Task(
            title: "Работа над проектом",
            description: "Выделить время для работы над проектом на работе. Сфокусироваться на выполнении важных задач.",
            isCompleted: true,
            date: Calendar.current.date(byAdding: .day, value: 7, to: Date()) ?? Date()
        ),
        Task(
            title: "Вечерний отдых",
            description: "Найти время для расслабления перед сном: посмотреть фильм или послушать музыку",
            isCompleted: false,
            date: Calendar.current.date(byAdding: .day, value: -5, to: Date()) ?? Date()
        ),
        Task(
            title: "Зарядка утром",
            description: "Сделать утреннюю зарядку для бодрости на весь день",
            isCompleted: false,
            date: Calendar.current.date(byAdding: .day, value: -5, to: Date()) ?? Date()
        )
    ]
}
