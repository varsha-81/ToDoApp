#if canImport(SwiftUI)
import SwiftUI
import TodoCore

struct TaskFormView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var title: String
    let screenTitle: String
    let onSave: (String) -> Void

    init(screenTitle: String, initialTitle: String = "", onSave: @escaping (String)->Void){
        self.screenTitle = screenTitle
        self.onSave = onSave
        _title = State(initialTitle: initialTitle)
    }

    var body: some View {
        NavigationStack{
            Form{
                TextField("Task title", text:$title)
            }
            .navigationTitle(screenTitle)
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar{
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {dismiss()}
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save"){
                        onSave(title)
                        dismiss()
                    }
                    .disabled(TodoItem.make(title: title) == nil)
                }
            }
        }
    }
}
#endif