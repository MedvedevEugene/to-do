
import SwiftUI

struct EditTaskVIPERView: View {
    let task: TaskEntity
    @ObservedObject var taskViewModel: TaskVIPERViewModel
    @Environment(\.presentationMode) var presentationMode
    
    @State private var title: String
    @State private var description: String
    @State private var selectedDate: Date
    @State private var isCompleted: Bool
    @State private var showingDatePicker = false
    @State private var showingSaveAlert = false
    
    init(task: TaskEntity, taskViewModel: TaskVIPERViewModel) {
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
                        TextField("Название задачи", text: $title)
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 20)
                            .padding(.bottom, 4)
                        
                        HStack {
                            Text(selectedDate, style: .date)
                                .font(.system(size: 15))
                                .foregroundColor(.gray)
                                .padding(.horizontal, 20)
                                .padding(.bottom, 20)
                                .onTapGesture {
                                    showingDatePicker = true
                                }
                            
                            Spacer()
                        }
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
                        
                        TextEditor(text: $description)
                            .font(.system(size: 17))
                            .foregroundColor(.white)
                            .background(Color.black)
                            .scrollContentBackground(.hidden)
                            .padding(.horizontal, 20)
                        
                        HStack {
                            Toggle("Выполнена", isOn: $isCompleted)
                                .font(.system(size: 17, weight: .medium))
                                .foregroundColor(.white)
                                .toggleStyle(SwitchToggleStyle(tint: .yellow))
                            
                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 16)
                    }
                    
                    Spacer()
                }
            }
            .navigationBarHidden(true)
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
        return title != task.title ||
               description != task.description ||
               selectedDate != task.date ||
               isCompleted != task.isCompleted
    }
    
    private func saveTask() {
        var updatedTask = task
        updatedTask.title = title
        updatedTask.description = description
        updatedTask.isCompleted = isCompleted
        updatedTask.date = selectedDate
        taskViewModel.updateTask(updatedTask)
        presentationMode.wrappedValue.dismiss()
    }
}

#Preview {
    EditTaskVIPERView(
        task: TaskEntity(title: "Sample Task", description: "Sample Description"),
        taskViewModel: TaskVIPERViewModel()
    )
}
