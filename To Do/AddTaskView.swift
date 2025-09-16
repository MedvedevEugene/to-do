//
//  AddTaskView.swift
//  To Do
//
//  Created by Евгений Медведев on 16.09.2025.
//

import SwiftUI

struct AddTaskView: View {
    @ObservedObject var taskViewModel: TaskViewModel
    @Environment(\.presentationMode) var presentationMode
    
    @State private var title = ""
    @State private var description = ""
    @State private var selectedDate = Date()
    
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
                    }
                    .padding(.horizontal, 20)
                    
                    Spacer()
                    
                    Button(action: saveTask) {
                        Text("Сохранить")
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
        let newTask = Task(
            title: title,
            description: description,
            isCompleted: false,
            date: selectedDate
        )
        taskViewModel.addTask(newTask)
        presentationMode.wrappedValue.dismiss()
    }
}

#Preview {
    AddTaskView(taskViewModel: TaskViewModel())
}
