
import SwiftUI

struct TaskVIPERView: View {
    @StateObject private var taskViewModel = TaskVIPERViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: 20) {
                        HStack {
                            Text("Задачи (VIPER)")
                                .font(.system(size: 34, weight: .bold))
                                .foregroundColor(.white)
                            Spacer()
                        }
                        
                        HStack(spacing: 12) {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.gray)
                                .font(.system(size: 16))
                            
                            TextField("Search", text: $taskViewModel.searchText)
                                .textFieldStyle(PlainTextFieldStyle())
                                .foregroundColor(.white)
                                .font(.system(size: 16))
                                .onChange(of: taskViewModel.searchText) { _ in
                                    taskViewModel.searchTasks()
                                }
                            
                            Image(systemName: "mic")
                                .foregroundColor(.gray)
                                .font(.system(size: 16))
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
                        .background(Color.gray.opacity(0.15))
                        .cornerRadius(12)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    
                    if taskViewModel.isLoading {
                        VStack {
                            Spacer()
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .yellow))
                                .scaleEffect(1.5)
                            Text("Загрузка задач...")
                                .foregroundColor(.white)
                                .font(.system(size: 16))
                                .padding(.top, 16)
                            Spacer()
                        }
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(taskViewModel.filteredTasks, id: \.id) { task in
                                    TaskVIPERRowView(task: task, taskViewModel: taskViewModel)
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.top, 20)
                        }
                    }
                    
                    Spacer()
                    
                    HStack {
                        Spacer()
                        
                        Text("\(taskViewModel.uncompletedTasksCount) Задач")
                            .foregroundColor(.white)
                            .font(.system(size: 17, weight: .semibold))
                        
                        Spacer()
                        
                        Button(action: {
                            taskViewModel.showAddTask()
                        }) {
                            Image(systemName: "pencil")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.white)
                                .frame(width: 44, height: 44)
                                .background(Color.yellow)
                                .cornerRadius(10)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 18)
                    .background(Color.gray.opacity(0.25))
                }
            }
            .navigationBarHidden(true)
        }
        .sheet(isPresented: $taskViewModel.showingAddTask) {
            AddTaskVIPERView(taskViewModel: taskViewModel)
        }
        .sheet(item: $taskViewModel.editingTask) { task in
            EditTaskVIPERView(task: task, taskViewModel: taskViewModel)
        }
        .alert("Ошибка", isPresented: .constant(taskViewModel.errorMessage != nil)) {
            Button("OK") {
                taskViewModel.errorMessage = nil
            }
        } message: {
            Text(taskViewModel.errorMessage ?? "")
        }
    }
}

#Preview {
    TaskVIPERView()
}
