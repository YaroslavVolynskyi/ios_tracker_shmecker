import SwiftUI

struct DayNoteCard: View {
    let entry: DayEntry
    var onNoteSaved: (String?) -> Void
    var onDismiss: () -> Void

    @State private var isEditing = false
    @State private var noteText = ""

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            VStack(alignment: .leading, spacing: 16) {
                // Header
                header

                Divider()
                    .background(AppColors.divider)

                // Note content
                noteContent
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(AppColors.card)
                    .shadow(color: .black.opacity(0.12), radius: 20, y: -4)
            )
            .padding(.horizontal, 12)
            .padding(.bottom, 200)
        }
        .onAppear {
            noteText = entry.note ?? ""
        }
    }

    // MARK: - Header

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(entry.date.dayNoteHeaderFormat)
                    .font(.headline)
                    .foregroundStyle(AppColors.textPrimary)

                // Activity badges
                HStack(spacing: 6) {
                    ForEach(entry.activityTypes) { type in
                        HStack(spacing: 3) {
                            Text(type.emoji)
                                .font(.caption2)
                            Text(type.label)
                                .font(.caption2.bold())
                                .foregroundStyle(type.dotColor)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(
                            Capsule()
                                .fill(type.buttonBackground)
                        )
                    }
                }
            }

            Spacer()

            Button {
                onDismiss()
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.title3)
                    .foregroundStyle(AppColors.textMuted)
            }
        }
    }

    // MARK: - Note Content

    @ViewBuilder
    private var noteContent: some View {
        if isEditing {
            editingView
        } else if entry.hasNote {
            existingNoteView
        } else {
            emptyNoteView
        }
    }

    private var editingView: some View {
        VStack(spacing: 12) {
            TextField("e.g. 80 kg, felt strong", text: $noteText, axis: .vertical)
                .textFieldStyle(.plain)
                .font(.body)
                .foregroundStyle(AppColors.textPrimary)
                .padding(12)
                .background(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(AppColors.emptyCell)
                )
                .lineLimit(3...6)

            HStack {
                Button("Cancel") {
                    noteText = entry.note ?? ""
                    isEditing = false
                }
                .foregroundStyle(AppColors.textMuted)

                Spacer()

                Button("Save") {
                    let trimmed = noteText.trimmingCharacters(in: .whitespacesAndNewlines)
                    onNoteSaved(trimmed.isEmpty ? nil : trimmed)
                    isEditing = false
                }
                .font(.body.bold())
                .foregroundStyle(Color(hex: 0xAA30C8))
            }
        }
    }

    private var existingNoteView: some View {
        Button {
            isEditing = true
        } label: {
            HStack {
                Text("📝")
                Text(entry.note ?? "")
                    .font(.body)
                    .foregroundStyle(AppColors.textPrimary)
                    .multilineTextAlignment(.leading)
                Spacer()
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(AppColors.emptyCell)
            )
        }
    }

    private var emptyNoteView: some View {
        Button {
            isEditing = true
        } label: {
            HStack {
                Image(systemName: "plus.circle")
                Text("Add note")
            }
            .font(.body)
            .foregroundStyle(AppColors.textMuted)
            .frame(maxWidth: .infinity)
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .strokeBorder(AppColors.divider, style: StrokeStyle(lineWidth: 1, dash: [6]))
            )
        }
    }
}
