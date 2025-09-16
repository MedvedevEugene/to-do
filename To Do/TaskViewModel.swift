//
//  TaskViewModel.swift
//  To Do
//
//  Created by Евгений Медведев on 16.09.2025.
//

import Foundation
import SwiftUI

class TaskViewModel: ObservableObject {
    @Published var tasks: [Task] = []
    @Published var searchText: String = ""
    @Published var showingAddTask = false
    @Published var editingTask: Task?
    
    init() {
        loadTasks()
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
        tasks.append(task)
        saveTasks()
    }
    
    func updateTask(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index] = task
            saveTasks()
        }
    }
    
    func deleteTask(_ task: Task) {
        tasks.removeAll { $0.id == task.id }
        saveTasks()
    }
    
    func toggleTaskCompletion(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index].isCompleted.toggle()
            saveTasks()
        }
    }
    
    func startEditing(_ task: Task) {
        editingTask = task
    }
    
    func stopEditing() {
        editingTask = nil
    }
    
    private func saveTasks() {
    }
    
    private func loadTasks() {
        tasks = Task.sampleTasks
    }
}
