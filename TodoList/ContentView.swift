//
//  ContentView.swift
//  TodoList
//
//  Created by Ryan on 17/08/2025.
//

// list of todos
// add todo
// delete todo
// display todos

import SwiftUI

// a todo item
struct Todo: Identifiable, Codable {
    var id = UUID()
    var text: String
}

struct ContentView: View {
    // storing data persistantly
    // an array of todo items
    @State private var todos: [Todo] = []
    // a new todo item
    @State private var newTodo: String = ""
    
    // persistent data for todos
    @AppStorage("todos") private var todosData: Data = Data()
    
    var body: some View {
        NavigationView {
            VStack {
                List {
                    Section("Todo List") {
                        ForEach(todos) { todo in
                            Text(todo.text)
                        }
                        .onDelete(perform: deleteTodo)
                        .onMove(perform: moveTodo)
                    }
                    
                    Section("Add/Remove todo") {
                        TextField("New Todo", text: $newTodo)
                        
                        Button("Add Item") {
                            addTodo(newTodo: newTodo)
                        }
                    }
                }
                .background(Color.clear)
            }
            .navigationTitle("My Todo List")
            .toolbar {
                EditButton()
            }
        }
        .onAppear {
            loadTodos()
        }
    }
    
    private func loadTodos() {
        // decode the todo items persistant Data() to String
        todos = (try? JSONDecoder().decode([Todo].self, from: todosData)) ?? []
    }
    
    // encode the String to persistant Data()
    private func saveTodos() {
        todosData = (try? JSONEncoder().encode(todos)) ?? Data()
    }
    
    // delete a todo item at an index in the todolist
    private func deleteTodo(at offsets: IndexSet) {
        todos.remove(atOffsets: offsets)
        // String to persistant Data()
        saveTodos()
    }

    // add a new todo item to the todolist
    private func addTodo(newTodo: String) {
        guard !newTodo.isEmpty else { return }
        todos.append(Todo(text: newTodo))
        // String to persistant Data()
        saveTodos()
        self.newTodo = ""
    }
    
    // move the todo item in the todo list by its index
    private func moveTodo(fromIndex: IndexSet, newIndex: Int) {
        todos.move(fromOffsets: fromIndex, toOffset: newIndex)
        // String to persistant Data()

        saveTodos()
    }
}

#Preview {
    ContentView()
}
