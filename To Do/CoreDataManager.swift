
import Foundation
import CoreData
import SwiftUI

class CoreDataManager: ObservableObject {
    static let shared = CoreDataManager()
    
    let container: NSPersistentContainer
    
    init() {
        container = NSPersistentContainer(name: "TaskDataModel")
        
        container.loadPersistentStores { _, error in
            if let error = error {
                print("CoreData error: \(error)")
                fatalError("Core Data failed to load: \(error.localizedDescription)")
            }
        }
        
        container.viewContext.automaticallyMergesChangesFromParent = true
    }
    
    func save() {
        let context = container.viewContext
        
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Save error: \(error)")
            }
        }
    }
    
    func fetchTasks() -> [Task] {
        let request: NSFetchRequest<NSManagedObject> = NSFetchRequest<NSManagedObject>(entityName: "TaskEntity")
        request.sortDescriptors = [NSSortDescriptor(key: "date", ascending: false)]
        
        do {
            let taskEntities = try container.viewContext.fetch(request)
            return taskEntities.map { entity in
                Task(
                    id: entity.value(forKey: "id") as? UUID ?? UUID(),
                    title: entity.value(forKey: "title") as? String ?? "",
                    description: entity.value(forKey: "taskDescription") as? String ?? "",
                    isCompleted: entity.value(forKey: "isCompleted") as? Bool ?? false,
                    date: entity.value(forKey: "date") as? Date ?? Date()
                )
            }
        } catch {
            print("Fetch error: \(error)")
            return []
        }
    }
    
    func saveTask(_ task: Task) {
        let context = container.viewContext
        let entity = NSEntityDescription.entity(forEntityName: "TaskEntity", in: context)!
        let taskEntity = NSManagedObject(entity: entity, insertInto: context)
        
        taskEntity.setValue(task.id, forKey: "id")
        taskEntity.setValue(task.title, forKey: "title")
        taskEntity.setValue(task.description, forKey: "taskDescription")
        taskEntity.setValue(task.isCompleted, forKey: "isCompleted")
        taskEntity.setValue(task.date, forKey: "date")
        
        save()
    }
    
    func updateTask(_ task: Task) {
        let request: NSFetchRequest<NSManagedObject> = NSFetchRequest<NSManagedObject>(entityName: "TaskEntity")
        request.predicate = NSPredicate(format: "id == %@", task.id as CVarArg)
        
        do {
            let taskEntities = try container.viewContext.fetch(request)
            if let entity = taskEntities.first {
                entity.setValue(task.title, forKey: "title")
                entity.setValue(task.description, forKey: "taskDescription")
                entity.setValue(task.isCompleted, forKey: "isCompleted")
                entity.setValue(task.date, forKey: "date")
                save()
            }
        } catch {
            print("Update error: \(error)")
        }
    }
    
    func deleteTask(_ task: Task) {
        let request: NSFetchRequest<NSManagedObject> = NSFetchRequest<NSManagedObject>(entityName: "TaskEntity")
        request.predicate = NSPredicate(format: "id == %@", task.id as CVarArg)
        
        do {
            let taskEntities = try container.viewContext.fetch(request)
            if let entity = taskEntities.first {
                container.viewContext.delete(entity)
                save()
            }
        } catch {
            print("Delete error: \(error)")
        }
    }
}