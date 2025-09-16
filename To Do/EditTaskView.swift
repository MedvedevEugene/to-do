//
//  EditTaskView.swift
//  To Do
//
//  Created by Евгений Медведев on 16.09.2025.
//

import SwiftUI

struct EditTaskView: View {
    let task: Task
    @ObservedObject var taskViewModel: TaskViewModel
    @Environment(\.presentationMode) var presentationMode
    
    @State private var title: String
    @State private var description: String
    @State private var selectedDate: Date
    @State private var isCompleted: Bool
    
    init(task: Task, taskViewModel: TaskViewModel) {
        self.task = task
        self.taskViewModel = taskViewModel
        self._title = State(initialValue: task.title)
        self._description = State(initialValue: task.description)
        self._selectedDate = State(initialValue: task.date)
        self._isCompleted = State(initialValue: task.isCompleted)
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black
                    .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    HStack {
                        Button(action: {
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            HStack(spacing: 4) {
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 16, weight: .medium))
                                Text("Назад")
                                    .font(.system(size: 17, weight: .medium))
                            }
                            .foregroundColor(.yellow)
                        }
                        
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    
                    VStack(alignment: .leading, spacing: 20) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Название задачи")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            TextField("Введите название", text: $title)
                                .textFieldStyle(PlainTextFieldStyle())
                                .padding()
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(10)
                                .foregroundColor(.white)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Описание")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            TextField("Введите описание", text: $description, axis: .vertical)
                                .textFieldStyle(PlainTextFieldStyle())
                                .padding()
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(10)
                                .foregroundColor(.white)
                                .lineLimit(3...6)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Дата")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            DatePicker("", selection: $selectedDate, displayedComponents: .date)
                                .datePickerStyle(CompactDatePickerStyle())
                                .colorScheme(.dark)
                        }
                        
                        HStack {
                            Text("Выполнено")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            Toggle("", isOn: $isCompleted)
                                .toggleStyle(SwitchToggleStyle(tint: .yellow))
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    Spacer()
                    
                    Button(action: saveTask) {
                        Text("Сохранить изменения")
                            .font(.headline)
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.yellow)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                    .disabled(title.isEmpty)
                    .opacity(title.isEmpty ? 0.5 : 1.0)
                }
            }
            .navigationBarHidden(true)
        }
    }
    
    private func saveTask() {
        let updatedTask = Task(
            title: title,
            description: description,
            isCompleted: isCompleted,
            date: selectedDate
        )
        taskViewModel.updateTask(updatedTask)
        presentationMode.wrappedValue.dismiss()
    }
}

#Preview {
    EditTaskView(
        task: Task.sampleTasks[0],
        taskViewModel: TaskViewModel()
    )
}
