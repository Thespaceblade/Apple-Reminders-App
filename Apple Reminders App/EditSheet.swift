//
//  EditSheet.swift
//  Apple Reminders App
//
//  Created by Jason Charwin on 10/21/25.
//

import SwiftUI

struct EditSheet: View {
    @Binding var title: String
    @Binding var selectedColor: Color
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                // Title row
                HStack(spacing: 12) {
                    Image(systemName: "list.bullet.circle.fill")
                        .font(.system(size: 32, weight: .semibold))
                    TextField("List name", text: $title)
                        .font(.system(size: 24, weight: .bold))
                }
                .padding()
                .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16))

                // Color picker grid
                ColorChooser(selectedColor: $selectedColor)

                Spacer()
            }
            .foregroundStyle(selectedColor)
            .padding()
            .navigationTitle("Edit List")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var t = "My Reminders"
    @Previewable @State var c: Color = .blue
    EditSheet(title: $t, selectedColor: $c)
        .preferredColorScheme(.dark)
}
