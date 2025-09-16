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
    @State private var showingDatePicker = false
    @State private var showingSaveAlert = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    HStack {
                        Button(action: {
                            if hasChanges() {
                                showingSaveAlert = true
                            } else {
                                presentationMode.wrappedValue.dismiss()
                            }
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
                    .padding(.bottom, 16)
                    
                    VStack(alignment: .leading, spacing: 0) {
                        ZStack(alignment: .leading) {
                            if title.isEmpty {
                                Text("Название задачи")
                                    .font(.system(size: 28, weight: .bold))
                                    .foregroundColor(.gray.opacity(0.7))
                                    .padding(.horizontal, 20)
                                    .padding(.bottom, 4)
                                    .allowsHitTesting(false)
                            }
                            
                            TextField("", text: $title)
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 20)
                                .padding(.bottom, 4)
                        }
                        
                        HStack {
                            Text(selectedDate, style: .date)
                                .font(.system(size: 15))
                                .foregroundColor(.gray)
                                .padding(.horizontal, 20)
                                .padding(.bottom, 8)
                                .onTapGesture {
                                    showingDatePicker = true
                                }
                            
                            Spacer()
                        }
                        
                        ZStack(alignment: .topLeading) {
                            TextEditor(text: $description)
                                .font(.system(size: 17))
                                .foregroundColor(.white)
                                .background(Color.black)
                                .scrollContentBackground(.hidden)
                                .padding(.horizontal, 20)
                            
                            if description.isEmpty {
                                Text("Описание задачи")
                                    .font(.system(size: 17))
                                    .foregroundColor(.gray.opacity(0.7))
                                    .padding(.horizontal, 24)
                                    .padding(.top, 8)
                                    .allowsHitTesting(false)
                            }
                        }
                    }
                    
                    Spacer()
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showingDatePicker) {
                ZStack {
                    Color.black.ignoresSafeArea()
                    
                    HStack {
                        Spacer()
                        
                        VStack(spacing: 0) {
                            Spacer()
                                .frame(height: 100)
                            
                            DatePicker("", selection: $selectedDate, displayedComponents: .date)
                                .datePickerStyle(WheelDatePickerStyle())
                                .colorScheme(.dark)
                                .frame(width: 300)
                            
                            Button("Готово") {
                                showingDatePicker = false
                            }
                            .foregroundColor(.yellow)
                            .padding()
                            
                            Spacer()
                                .frame(height: 100)
                        }
                        
                        Spacer()
                    }
                }
            }
            .alert("Сохранить изменения?", isPresented: $showingSaveAlert) {
                Button("Отмена", role: .cancel) { }
                Button("Не сохранять", role: .destructive) {
                    presentationMode.wrappedValue.dismiss()
                }
                Button("Сохранить") {
                    saveTask()
                }
            } message: {
                Text("У вас есть несохраненные изменения. Хотите сохранить их?")
            }
        }
    }
    
    private func hasChanges() -> Bool {
        return !title.isEmpty || !description.isEmpty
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