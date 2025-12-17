import SwiftUI
import SwiftData

struct ContentView: View {

    // SwiftData context
    @Environment(\.modelContext) private var modelContext

    // Fetch items
    @Query private var items: [Item]

    @State private var isAlertShowing = false
    @State private var newItemTitle = ""

    var body: some View {
        NavigationStack {
            List {
                ForEach(items) { item in
                    Text(item.title)
                }
                .onDelete(perform: deleteItem)
            }
            .navigationTitle("Grocery Items")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isAlertShowing = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .overlay {
                if items.isEmpty {
                    ContentUnavailableView(
                        "No Grocery Items",
                        systemImage: "cart",
                        description: Text("Tap + to add a new item")
                    )
                }
            }
            .alert("Add Grocery Item", isPresented: $isAlertShowing) {
                TextField("Item name", text: $newItemTitle)

                Button("Add") {
                    addItem()
                    isAlertShowing = false
                }

                Button("Cancel", role: .cancel) {
                    newItemTitle = ""
                }
            }
        }
    }

    // MARK: - Functions

    private func addItem() {
        guard !newItemTitle.isEmpty else { return }
        let item = Item(title: newItemTitle)
        modelContext.insert(item)
        newItemTitle = ""
    }

    private func deleteItem(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(items[index])
        }
    }
}
