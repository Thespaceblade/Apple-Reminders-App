//
//  ContentView.swift
//  Apple Reminders App
//
//  Created by Jason Charwin on 10/21/25.
//

import SwiftUI

struct ContentView: View {
    @State private var isEditing: Bool = false
    @State private var page: RemindersPage = RemindersPage(
        title: "My Reminders",
        items: [
            Reminder(title: "Finish COMP110 HW"),
            Reminder(title: "Email project team"),
            Reminder(title: "Gym at 6 PM", isCompleted: true)
        ],
        color: .blue
    )

    var body: some View {
        VStack(spacing: 12) {

            // Header
            HeaderView(page: $page, isEditing: $isEditing)

            // List of reminders
            List {
                ForEach($page.items) { $reminder in
                    ReminderRow(reminder: $reminder, accent: page.color)
                }
                .onDelete { indexSet in
                    page.items.remove(atOffsets: indexSet)
                }
            }
            .listStyle(.plain)

            // Footer - add new item
            FooterView(accent: page.color) { newTitle in
                page.items.append(Reminder(title: newTitle))
            }
        }
        .sheet(isPresented: $isEditing) {
            EditSheet(title: $page.title, selectedColor: $page.color)
        }
    }
}

// MARK: - Header
private struct HeaderView: View {
    @Binding var page: RemindersPage
    @Binding var isEditing: Bool

    var remainingCount: Int { page.items.filter { !$0.isCompleted }.count }

    var body: some View {
        HStack(alignment: .lastTextBaseline) {
            VStack(alignment: .leading, spacing: 4) {
                Text(page.title)
                    .font(.system(size: 34, weight: .bold))
                Text("\(remainingCount) remaining")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Button {
                isEditing = true
            } label: {
                Image(systemName: "slider.horizontal.3")
                    .imageScale(.large)
                    .foregroundStyle(page.color)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal)
        .padding(.top, 8)
    }
}

// MARK: - Row
private struct ReminderRow: View {
    @Binding var reminder: Reminder
    let accent: Color

    var body: some View {
        HStack(spacing: 12) {
            Button {
                reminder.isCompleted.toggle()
            } label: {
                Image(systemName: reminder.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(reminder.isCompleted ? accent : .secondary)
                    .font(.title3)
            }
            .buttonStyle(.plain)

            TextField("Reminder", text: $reminder.title)
                .strikethrough(reminder.isCompleted, color: .secondary)
                .foregroundStyle(reminder.isCompleted ? .secondary : .primary)

            Spacer()
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Footer (Add new)
private struct FooterView: View {
    let accent: Color
    var onAdd: (String) -> Void

    @State private var newTitle: String = ""

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "plus.circle.fill")
                .foregroundStyle(accent)
                .font(.title3)

            TextField("New reminder", text: $newTitle)
                .textFieldStyle(.roundedBorder)
                .onSubmit { add() }

            Button("Add") { add() }
                .buttonStyle(.borderedProminent)
                .tint(accent)
        }
        .padding(.horizontal)
        .padding(.bottom, 10)
    }

    private func add() {
        let trimmed = newTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        onAdd(trimmed)
        newTitle = ""
    }
}

#Preview {
    ContentView()
        .preferredColorScheme(.dark)
}
