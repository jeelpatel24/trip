import SwiftUI

struct ContentView: View {
    // State properties for user inputs
    @State private var tripTitle = ""
    @State private var tripLocation = ""
    @State private var tripStartDate = Date()
    @State private var tripEndDate = Date()
    @State private var tripNotes = ""
    @State private var displaySummaryAlert = false
    
    // Helper functions for input checks
    private func checkTitleLength() -> Bool {
        return tripTitle.count >= 2
    }
    
    private func checkLocationLength() -> Bool {
        return tripLocation.count >= 2
    }
    
    private func checkDateOrder() -> Bool {
        return tripStartDate <= tripEndDate
    }
    
    private func checkNotesLength() -> Bool {
        return tripNotes.count <= 250
    }
    
    private func checkAllInputs() -> Bool {
        let titleOk = checkTitleLength()
        let locationOk = checkLocationLength()
        let datesOk = checkDateOrder()
        let notesOk = checkNotesLength()
        return titleOk && locationOk && datesOk && notesOk
    }
    
    // Calculate days between dates
    private func calculateTripDays() -> Int {
        let dateCalculator = Calendar.current
        let dayDifference = dateCalculator.dateComponents([.day], from: tripStartDate, to: tripEndDate).day ?? 1
        if dayDifference < 1 {
            return 1
        } else {
            return dayDifference
        }
    }
    
    // Format dates for display
    private func formatDateRange() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium
        let startFormatted = dateFormatter.string(from: tripStartDate)
        let endFormatted = dateFormatter.string(from: tripEndDate)
        return startFormatted + " to " + endFormatted
    }
    
    // Prepare notes for alert display
    private func prepareAlertNotes() -> String {
        if tripNotes.count > 150 {
            let truncated = String(tripNotes.prefix(147))
            return truncated + "..."
        } else {
            return tripNotes
        }
    }
    
    var body: some View {
        VStack(spacing: 10) {
            // Header
            Text("Travel Journal")
                .modifier(TitleStyle())
            
            // Form container
            Form {
                // Title input
                VStack(alignment: .leading, spacing: 4) {
                    TextField("Enter Title", text: $tripTitle)
                        .padding(8)
                        .overlay(
                            Rectangle().stroke(Color.gray, lineWidth: 1)
                        )
                    if !tripTitle.isEmpty && !checkTitleLength() {
                        Text("At least 2 characters")
                            .font(.caption2)
                            .foregroundColor(.red)
                    }
                }
                
                // Location input
                VStack(alignment: .leading, spacing: 4) {
                    TextField("Enter Location", text: $tripLocation)
                        .padding(8)
                        .overlay(
                            Rectangle().stroke(Color.gray, lineWidth: 1)
                        )
                    if !tripLocation.isEmpty && !checkLocationLength() {
                        Text("At least 2 characters")
                            .font(.caption2)
                            .foregroundColor(.red)
                    }
                }
                
                // Start date input
                VStack(alignment: .leading, spacing: 4) {
                    DatePicker("Start Date", selection: $tripStartDate, displayedComponents: .date)
                        .padding(.vertical, 4)
                    if !checkDateOrder() {
                        Text("Start date must be on or before end date")
                            .font(.caption2)
                            .foregroundColor(.red)
                    }
                }
                
                // End date input
                DatePicker("End Date", selection: $tripEndDate, displayedComponents: .date)
                    .padding(.vertical, 4)
                
                // Notes input
                VStack(alignment: .leading, spacing: 4) {
                    ZStack(alignment: .topLeading) {
                        TextEditor(text: $tripNotes)
                            .frame(height: 90)
                            .padding(4)
                            .overlay(
                                Rectangle().stroke(Color.gray, lineWidth: 1)
                            )
                        if tripNotes.isEmpty {
                            Text("Enter Notes")
                                .foregroundColor(.gray)
                                .padding(8)
                        }
                    }
                    Text("Characters: \(tripNotes.count)/250")
                        .font(.caption2)
                        .foregroundColor(checkNotesLength() ? .gray : .red)
                    if !checkNotesLength() {
                        Text("Maximum 250 characters")
                            .font(.caption2)
                            .foregroundColor(.red)
                    }
                }
            }
            .modifier(CardStyle())
            
            // Buttons
            HStack(spacing: 10) {
                Button("Save Trip") {
                    displaySummaryAlert = true
                }
                .padding(8)
                .frame(maxWidth: .infinity)
                .background(checkAllInputs() ? Color.green : Color.gray)
                .foregroundColor(.white)
                .clipShape(Capsule())
                .disabled(!checkAllInputs())
                
                Button("Clear All") {
                    tripTitle = ""
                    tripLocation = ""
                    tripStartDate = Date()
                    tripEndDate = Date()
                    tripNotes = ""
                }
                .padding(8)
                .frame(maxWidth: .infinity)
                .background(Color.orange)
                .foregroundColor(.white)
                .clipShape(Capsule())
            }
            .padding(.horizontal)
            
            // Footer
            Text("Enter trip details to save and view summary.")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.top, 8)
            
            Spacer()
        }
        .padding()
        .alert(isPresented: $displaySummaryAlert) {
            Alert(
                title: Text("Trip Saved"),
                message: Text("Title: \(tripTitle)\nLocation: \(tripLocation)\nDate Range: \(formatDateRange())\nDuration: \(calculateTripDays()) day(s)\nNotes: \(prepareAlertNotes())"),
                dismissButton: .default(Text("OK"))
            )
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .preferredColorScheme(.light)
        ContentView()
            .preferredColorScheme(.dark)
    }
}
