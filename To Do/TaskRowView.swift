//
//  TaskRowView.swift
//  To Do
//
//  Created by Евгений Медведев on 16.09.2025.
//

import SwiftUI

struct TaskRowView: View {
    let task: Task
    let taskViewModel: TaskViewModel
    @State private var showingActionSheet = false
    
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yy"
        return formatter
    }
    
    var body: some View {
        VStack(spacing: 12) {
            HStack(alignment: .top, spacing: 16) {
                Button(action: {
                    taskViewModel.toggleTaskCompletion(task)
                }) {
                    ZStack {
                        Circle()
                            .fill(task.isCompleted ? Color.yellow : Color.clear)
                            .frame(width: 24, height: 24)
                            .overlay(
                                Circle()
                                    .stroke(Color.white, lineWidth: 2)
                            )
                        
                        if task.isCompleted {
                            Image(systemName: "checkmark")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.white)
                        }
                    }
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(task.title)
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                        .strikethrough(task.isCompleted)
                    
                    Text(task.description)
                        .font(.system(size: 15))
                        .foregroundColor(.gray)
                        .lineLimit(3)
                        .strikethrough(task.isCompleted)
                    
                    Text(dateFormatter.string(from: task.date))
                        .font(.system(size: 13))
                        .foregroundColor(.gray)
                }
                
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 20)
            .background(Color.gray.opacity(0.1))
            .cornerRadius(16)
            .contentShape(Rectangle())
            .onTapGesture {
                showingActionSheet = true
            }
        }
        .confirmationDialog("Выберите действие", isPresented: $showingActionSheet, titleVisibility: .visible) {
            Button("Редактировать") {
                taskViewModel.startEditing(task)
            }
            
            Button("Поделиться") {
            }
            
            Button("Удалить", role: .destructive) {
                taskViewModel.deleteTask(task)
            }
            
            Button("Отмена", role: .cancel) { }
        }
    }
}

#Preview {
    TaskRowView(
        task: Task.sampleTasks[0],
        taskViewModel: TaskViewModel()
    )
    .background(Color.black)
}
