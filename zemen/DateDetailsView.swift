//
//  DateDetailsView.swift
//  zemen
//
//  Created by Leul Ayalew on 25/08/2025.
//

import SwiftUI

// MARK: - Date Details View
struct DateDetailsView: View {
    let ethiopianDate: EthiopianDate
    @Environment(\.dismiss) private var dismiss
    
    private var gregorianDate: Date {
        EthiopianCalendar.ethiopianToGregorian(ethiopianDate)
    }
    
    private var holiday: EthiopianHoliday? {
        EthiopianCalendar.getHoliday(for: ethiopianDate)
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Main date display
                    mainDateCard
                    
                    // Calendar comparison
                    calendarComparisonCard
                    
                    // Holiday information
                    if let holiday = holiday {
                        holidayCard(holiday)
                    }
                    
                    // Additional information
                    additionalInfoCard
                }
                .padding()
            }
            .background(EthiopianGradients.skyGradient.ignoresSafeArea())
            .navigationTitle("Date Details")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(.ethiopianGreen)
                }
            }
        }
    }
    
    private var mainDateCard: some View {
        VStack(spacing: 16) {
            // Ethiopian date
            VStack(spacing: 8) {
                Text(ethiopianDate.description)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.calendarText)
                    .multilineTextAlignment(.center)
                
                Text("Ethiopian Calendar")
                    .font(.subheadline)
                    .foregroundColor(.calendarSecondary)
            }
            
            Divider()
                .background(EthiopianGradients.flagGradient)
                .frame(height: 2)
            
            // Day of week
            Text(EthiopianCalendar.dayNames[EthiopianCalendar.dayOfWeek(for: ethiopianDate)])
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.ethiopianGreen)
        }
        .padding(24)
        .ethiopianCard()
    }
    
    private var calendarComparisonCard: some View {
        VStack(spacing: 16) {
            Text("Calendar Comparison")
                .font(.headline)
                .fontWeight(.semibold)
                .foregroundColor(.calendarText)
            
            HStack(spacing: 20) {
                // Ethiopian date
                VStack(spacing: 8) {
                    Text("Ethiopian")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.calendarSecondary)
                    
                    VStack(spacing: 4) {
                        Text("\(ethiopianDate.day)")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.ethiopianGreen)
                        
                        Text(ethiopianDate.monthName)
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.calendarText)
                        
                        Text("\(ethiopianDate.year)")
                            .font(.caption)
                            .foregroundColor(.calendarSecondary)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(Color.ethiopianGreen.opacity(0.1))
                .cornerRadius(12)
                
                // Gregorian date
                VStack(spacing: 8) {
                    Text("Gregorian")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.calendarSecondary)
                    
                    VStack(spacing: 4) {
                        Text("\(Calendar.current.component(.day, from: gregorianDate))")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.ethiopianBlue)
                        
                        Text(gregorianDate.formatted(.dateTime.month(.wide)))
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.calendarText)
                        
                        Text("\(Calendar.current.component(.year, from: gregorianDate))")
                            .font(.caption)
                            .foregroundColor(.calendarSecondary)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(Color.ethiopianBlue.opacity(0.1))
                .cornerRadius(12)
            }
        }
        .padding()
        .ethiopianCard()
    }
    
    private func holidayCard(_ holiday: EthiopianHoliday) -> some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: holiday.type == .religious ? "star.fill" : "flag.fill")
                    .foregroundColor(holiday.type == .religious ? .ethiopianRed : .ethiopianGold)
                
                Text("Holiday")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(.calendarText)
                
                Spacer()
                
                Text(holiday.type == .religious ? "Religious" : holiday.type == .national ? "National" : "Cultural")
                    .font(.caption)
                    .fontWeight(.medium)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(holiday.type == .religious ? Color.ethiopianRed.opacity(0.2) : Color.ethiopianGold.opacity(0.2))
                    .cornerRadius(6)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text(holiday.name)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundColor(.calendarText)
                
                Text(holiday.description)
                    .font(.subheadline)
                    .foregroundColor(.calendarSecondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
        .background(EthiopianGradients.holidayGradient.opacity(0.1))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(EthiopianGradients.holidayGradient, lineWidth: 1)
        )
    }
    
    private var additionalInfoCard: some View {
        VStack(spacing: 16) {
            Text("Additional Information")
                .font(.headline)
                .fontWeight(.semibold)
                .foregroundColor(.calendarText)
            
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 16) {
                InfoItem(
                    title: "Day of Year",
                    value: "\(dayOfYear)",
                    icon: "calendar.badge.plus"
                )
                
                InfoItem(
                    title: "Week of Year",
                    value: "\(weekOfYear)",
                    icon: "calendar.badge.clock"
                )
                
                InfoItem(
                    title: "Season",
                    value: season,
                    icon: "leaf.fill"
                )
                
                InfoItem(
                    title: "Quarter",
                    value: "Q\(quarter)",
                    icon: "chart.pie.fill"
                )
            }
        }
        .padding()
        .ethiopianCard()
    }
    
    // MARK: - Computed Properties
    
    private var dayOfYear: Int {
        let monthsBeforeCurrent = (1..<ethiopianDate.month).reduce(0) { sum, month in
            sum + EthiopianCalendar.daysInMonth(month, year: ethiopianDate.year)
        }
        return monthsBeforeCurrent + ethiopianDate.day
    }
    
    private var weekOfYear: Int {
        return (dayOfYear - 1) / 7 + 1
    }
    
    private var season: String {
        switch ethiopianDate.month {
        case 1...3: return "Autumn" // Sep-Nov
        case 4...6: return "Winter" // Dec-Feb
        case 7...9: return "Spring" // Mar-May
        case 10...12: return "Summer" // Jun-Aug
        case 13: return "Pagume" // Extra month
        default: return "Unknown"
        }
    }
    
    private var quarter: Int {
        return (ethiopianDate.month - 1) / 3 + 1
    }
}

// MARK: - Info Item Component
struct InfoItem: View {
    let title: String
    let value: String
    let icon: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.ethiopianGreen)
            
            Text(value)
                .font(.headline)
                .fontWeight(.semibold)
                .foregroundColor(.calendarText)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.calendarSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.ethiopianGreen.opacity(0.05))
        .cornerRadius(12)
    }
}

// MARK: - Preview
#Preview {
    DateDetailsView(ethiopianDate: EthiopianDate(year: 2016, month: 1, day: 1))
}
