
import SwiftUI

struct TaskVIPERRowView: View {
    let task: TaskEntity
    let taskViewModel: TaskVIPERViewModel
    @State private var showingActionSheet = false
    
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yy"
        return formatter
    }
    
    var body: some View {
        VStack(spacing: 0) {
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
                    
                    if !task.description.isEmpty {
                        Text(task.description)
                            .font(.system(size: 15))
                            .foregroundColor(.white)
                            .lineLimit(3)
                            .strikethrough(task.isCompleted)
                    }
                    
                    Text(dateFormatter.string(from: task.date))
                        .font(.system(size: 13))
                        .foregroundColor(.gray)
                }
                
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 20)
            .background(showingActionSheet ? Color.gray.opacity(0.3) : Color.gray.opacity(0.2))
            .cornerRadius(12)
            .contentShape(Rectangle())
            .contextMenu {
                Button(action: {
                    taskViewModel.startEditing(task)
                }) {
                    Label("Редактировать", systemImage: "pencil")
                }
                
                Button(action: {
                }) {
                    Label("Поделиться", systemImage: "square.and.arrow.up")
                }
                
                Button(role: .destructive, action: {
                    taskViewModel.deleteTask(task)
                }) {
                    Label("Удалить", systemImage: "trash")
                }
            }
        }
    }
}

#Preview {
    TaskVIPERRowView(
        task: TaskEntity(title: "Sample Task", description: "Sample Description"),
        taskViewModel: TaskVIPERViewModel()
    )
    .background(Color.black)
}
