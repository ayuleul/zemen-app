//
//  DateDetailsView.swift
//  zemen
//
//  Created by Leul Ayalew on 25/08/2025.
//

import SwiftUI
import AppKit

// MARK: - Theme Colors
struct ThemeColors {
    @Environment(\.colorScheme) var colorScheme
    
    static func primaryBackground(for colorScheme: ColorScheme) -> LinearGradient {
        switch colorScheme {
        case .dark:
            return LinearGradient(
                colors: [
                    Color(red: 0.08, green: 0.08, blue: 0.12),
                    Color(red: 0.05, green: 0.08, blue: 0.18)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        case .light:
            return LinearGradient(
                colors: [
                    Color(red: 0.95, green: 0.97, blue: 1.0),
                    Color(red: 0.9, green: 0.95, blue: 1.0)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        @unknown default:
            return LinearGradient(
                colors: [
                    Color(red: 0.08, green: 0.08, blue: 0.12),
                    Color(red: 0.05, green: 0.08, blue: 0.18)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
    }
    
    static func cardBackground(for colorScheme: ColorScheme) -> LinearGradient {
        switch colorScheme {
        case .dark:
            return LinearGradient(
                colors: [
                    Color(red: 0.12, green: 0.12, blue: 0.16),
                    Color(red: 0.08, green: 0.08, blue: 0.12)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        case .light:
            return LinearGradient(
                colors: [
                    Color.white,
                    Color(red: 0.98, green: 0.98, blue: 1.0)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        @unknown default:
            return LinearGradient(
                colors: [
                    Color(red: 0.12, green: 0.12, blue: 0.16),
                    Color(red: 0.08, green: 0.08, blue: 0.12)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
    }
    
    static func accentColor(for colorScheme: ColorScheme) -> Color {
        switch colorScheme {
        case .dark:
            return Color(red: 0.2, green: 0.6, blue: 1.0) // Bright blue
        case .light:
            return Color(red: 0.0, green: 0.4, blue: 0.8) // Darker blue
        @unknown default:
            return Color(red: 0.2, green: 0.6, blue: 1.0)
        }
    }
    
    static func highlightColor(for colorScheme: ColorScheme) -> Color {
        switch colorScheme {
        case .dark:
            return Color(red: 1.0, green: 0.4, blue: 0.4) // Bright red
        case .light:
            return Color(red: 0.8, green: 0.2, blue: 0.2) // Darker red
        @unknown default:
            return Color(red: 1.0, green: 0.4, blue: 0.4)
        }
    }
    
    static func textPrimary(for colorScheme: ColorScheme) -> Color {
        switch colorScheme {
        case .dark:
            return Color.white
        case .light:
            return Color(red: 0.1, green: 0.1, blue: 0.15)
        @unknown default:
            return Color.white
        }
    }
    
    static func textSecondary(for colorScheme: ColorScheme) -> Color {
        switch colorScheme {
        case .dark:
            return Color(red: 0.9, green: 0.9, blue: 0.9)
        case .light:
            return Color(red: 0.4, green: 0.4, blue: 0.5)
        @unknown default:
            return Color(red: 0.9, green: 0.9, blue: 0.9)
        }
    }
    
    static func borderColor(for colorScheme: ColorScheme) -> Color {
        switch colorScheme {
        case .dark:
            return Color.white.opacity(0.15)
        case .light:
            return Color(red: 0.8, green: 0.8, blue: 0.9)
        @unknown default:
            return Color.white.opacity(0.15)
        }
    }
}

// MARK: - Date Details View
struct DateDetailsView: View {
    @State private var ethiopianDate: EthiopianDate = EthiopianCalendar.getCurrentEthiopianDate()
    @State private var timer: Timer?
    @Environment(\.colorScheme) var colorScheme
    
    private var gregorianDate: Date {
        EthiopianCalendar.ethiopianToGregorian(ethiopianDate)
    }
    
    private var holiday: EthiopianHoliday? {
        EthiopianCalendar.getHoliday(for: ethiopianDate)
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header with today's date
            headerView
            
            // Month Calendar
            monthCalendarView
            
            // Open Calendar Button
            openCalendarButton
            
            // Today's holiday if any
            if let holiday = holiday {
                holidayCard(holiday)
            }
            
            // Info Cards Container
            infoCardsContainer
            
            Spacer()
        }
        .frame(width: 320, height: 520)
        .background(ThemeColors.primaryBackground(for: colorScheme))
        .onAppear {
            startTimer()
        }
        .onDisappear {
            stopTimer()
        }
    }
    
    private var headerView: some View {
        VStack(spacing: 12) {
            Text("Today")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(ThemeColors.textPrimary(for: colorScheme))
            
            Text(EthiopianCalendar.dayNames[EthiopianCalendar.dayOfWeek(for: ethiopianDate)])
                .font(.system(size: 14, weight: .regular))
                .foregroundColor(ThemeColors.accentColor(for: colorScheme))
        }
        .padding(.top, 20)
        .padding(.bottom, 16)
    }
    
    private var monthCalendarView: some View {
        VStack(spacing: 16) {
            // Month header
            HStack {
                Text(ethiopianDate.monthName.uppercased())
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(ThemeColors.textPrimary(for: colorScheme))
                
                Spacer()
            }
            .padding(.horizontal, 20)
            
            // Day headers
            HStack(spacing: 0) {
                ForEach(EthiopianCalendar.dayNamesEn, id: \.self) { day in
                    Text(day)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(ThemeColors.textSecondary(for: colorScheme))
                        .frame(maxWidth: .infinity)
                }
            }
            .padding(.horizontal, 20)
            
            // Calendar grid
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 8) {
                ForEach(calendarDays, id: \.self) { day in
                    if day == 0 {
                        Text("")
                            .frame(height: 32)
                    } else {
                        let isToday = day == ethiopianDate.day
                        let isHoliday = isHolidayDay(day)
                        
                        Text("\(day)")
                            .font(.system(size: 14, weight: isToday ? .bold : .regular))
                            .foregroundColor(
                                isToday ? ThemeColors.textPrimary(for: colorScheme) : 
                                (isHoliday ? ThemeColors.highlightColor(for: colorScheme) : ThemeColors.textPrimary(for: colorScheme))
                            )
                            .frame(width: 32, height: 32)
                            .background(
                                Circle()
                                    .fill(isToday ? ThemeColors.highlightColor(for: colorScheme) : Color.clear)
                            )
                            .overlay(
                                Circle()
                                    .stroke(isHoliday && !isToday ? ThemeColors.highlightColor(for: colorScheme) : Color.clear, lineWidth: 1)
                            )
                    }
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.vertical, 20)
        .background(ThemeColors.cardBackground(for: colorScheme))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(ThemeColors.borderColor(for: colorScheme), lineWidth: 1)
        )
        .padding(.horizontal, 20)
    }
    
    private var openCalendarButton: some View {
        Button(action: {
            openMainCalendarApp()
        }) {
            HStack(spacing: 8) {
                Image(systemName: "calendar.badge.plus")
                    .font(.system(size: 14, weight: .medium))
                
                Text("Open Full Calendar")
                    .font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(ThemeColors.textPrimary(for: colorScheme))
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(
                LinearGradient(
                    colors: [
                        ThemeColors.accentColor(for: colorScheme),
                        ThemeColors.accentColor(for: colorScheme).opacity(0.8)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .cornerRadius(8)
        }
        .buttonStyle(PlainButtonStyle())
        .padding(.horizontal, 20)
        .padding(.top, 16)
    }
    
    private func holidayCard(_ holiday: EthiopianHoliday) -> some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: holiday.type == .religious ? "star.fill" : "flag.fill")
                    .foregroundColor(ThemeColors.accentColor(for: colorScheme))
                    .font(.system(size: 14))
                
                Text("Today's Holiday")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(ThemeColors.textPrimary(for: colorScheme))
                
                Spacer()
                
                Text(holiday.type == .religious ? "Religious" : holiday.type == .national ? "National" : "Cultural")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(ThemeColors.textPrimary(for: colorScheme))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(ThemeColors.highlightColor(for: colorScheme))
                    .cornerRadius(6)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(holiday.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(ThemeColors.textPrimary(for: colorScheme))
                
                Text(holiday.description)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(ThemeColors.textSecondary(for: colorScheme))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(16)
        .background(ThemeColors.cardBackground(for: colorScheme))
        .cornerRadius(10)
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(ThemeColors.borderColor(for: colorScheme), lineWidth: 1)
        )
        .padding(.horizontal, 20)
        .padding(.top, 16)
    }
    
    private var infoCardsContainer: some View {
        VStack(spacing: 16) {
            HStack(spacing: 12) {
                InfoCard(
                    icon: "calendar.badge.plus",
                    value: "\(dayOfYear)",
                    label: "Day",
                    colorScheme: colorScheme
                )
                
                InfoCard(
                    icon: "calendar.badge.clock",
                    value: "\(weekOfYear)",
                    label: "Week",
                    colorScheme: colorScheme
                )
                
                InfoCard(
                    icon: "leaf.fill",
                    value: season,
                    label: "Season",
                    colorScheme: colorScheme
                )
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 20)
    }
    
    // MARK: - Calendar Helper Methods
    
    private var calendarDays: [Int] {
        let daysInMonth = EthiopianCalendar.daysInMonth(ethiopianDate.month, year: ethiopianDate.year)
        let firstDayOfWeek = getFirstDayOfWeek()
        
        var days: [Int] = []
        
        // Add empty cells for days before the first day of the month
        for _ in 0..<firstDayOfWeek {
            days.append(0)
        }
        
        // Add all days of the month
        for day in 1...daysInMonth {
            days.append(day)
        }
        
        return days
    }
    
    private func getFirstDayOfWeek() -> Int {
        let firstDayOfMonth = EthiopianDate(year: ethiopianDate.year, month: ethiopianDate.month, day: 1)
        return EthiopianCalendar.dayOfWeek(for: firstDayOfMonth)
    }
    
    private func isHolidayDay(_ day: Int) -> Bool {
        let testDate = EthiopianDate(year: ethiopianDate.year, month: ethiopianDate.month, day: day)
        return EthiopianCalendar.getHoliday(for: testDate) != nil
    }
    
    // MARK: - Timer Management
    
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { _ in
            ethiopianDate = EthiopianCalendar.getCurrentEthiopianDate()
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    // MARK: - App Actions
    
    private func openMainCalendarApp() {
        print("Posting OpenCalendarWindow notification")
        // Post notification to open calendar window
        NotificationCenter.default.post(name: NSNotification.Name("OpenCalendarWindow"), object: nil)
        print("Notification posted")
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
        case 1...3: return "Autumn"
        case 4...6: return "Winter"
        case 7...9: return "Spring"
        case 10...12: return "Summer"
        case 13: return "Pagume"
        default: return "Unknown"
        }
    }
}

// MARK: - Info Card Component
struct InfoCard: View {
    let icon: String
    let value: String
    let label: String
    let colorScheme: ColorScheme
    
    var body: some View {
        VStack(spacing: 8) {
            // Icon at the top
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundColor(ThemeColors.accentColor(for: colorScheme))
                .frame(height: 24)
            
            // Value in the middle
            Text(value)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(ThemeColors.textPrimary(for: colorScheme))
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            
            // Label at the bottom
            Text(label)
                .font(.system(size: 10, weight: .medium))
                .foregroundColor(ThemeColors.textSecondary(for: colorScheme))
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .padding(.horizontal, 8)
        .background(ThemeColors.cardBackground(for: colorScheme))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(ThemeColors.borderColor(for: colorScheme), lineWidth: 1)
        )
    }
}



// MARK: - Preview
#Preview {
    DateDetailsView()
}
