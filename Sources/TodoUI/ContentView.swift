#if canImport(SwiftUI)
import SwiftUI
import TodoCore

public struct ContentView: View{
    @State private var tasks: [TodoItem] = [
        TodoItem(title: "task 1"),
        TodoItem(title: "task 2", isCompleted: true),
    ]
    @State private var showingAddSheet = false
    @State private var taskToEdit: TodoItem?

    public init() {}

    public var body: some View {
        NavigationStack{
            Group {
                if tasks.isEmpty{
                    ContentUnavailableView("No tasks yet", systemImage: "checklist")
                }else{
                    List{
                        ForEach($tasks) { $task in 
                            HStack {
                                Button{
                                    task.isCompleted.toggle()
                                } label: {
                                    Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                                }
                                .buttonStyle(.plain)
                                Text(task.title)
                                    .strikethrough(task.isCompleted)
                                    .foregroundStyle(task.isCompleted ? .secondary : .primary)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .contentShappe(Rectangle())
                                    .onTapGesture{taskToEdit = task}
                            }
                        }
                        .OnDelete { offsets in 
                            tasks.remove(atOffsets: offsets)
                        }
                    }
                }
            }
            .navigationTitle("My Tasks")
            .toolbar{
                Button{
                    showingAddSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showingAddSheet){
                TaskFormView(screenTitle: "New Task") {title in
                    if let item = TodoItem.make(title: title){
                        tasks.append(item)
                    }
                }
            }
            .sheet(item: $taskToEdit) {task in 
                TaskFormView(screenTitle: "Edit Task", initialTitle: task.title) { newTitle in
                    guard let index = tasks.firstIndex(where: {$0.id == task.id}),
                        let valid = TodoItem.make(title: newTitle) else {return}
                    tasks[index].title = valid.title
                }
            }
        }
    }
}
#endif