//
//  CalendarViewModel.swift
//  zemen
//
//  Created by Leul Ayalew on 25/08/2025.
//

import SwiftUI
import Combine

// MARK: - Calendar View Mode
enum CalendarViewMode: CaseIterable {
    case day
    case week
    case month
    case year
    
    var title: String {
        switch self {
        case .day: return "Day"
        case .week: return "Week"
        case .month: return "Month"
        case .year: return "Year"
        }
    }
    
    var icon: String {
        switch self {
        case .day: return "calendar.day.timeline.left"
        case .week: return "calendar.badge.clock"
        case .month: return "calendar"
        case .year: return "calendar.circle"
        }
    }
    
    var shortcut: String {
        switch self {
        case .day: return "D"
        case .week: return "W"
        case .month: return "M"
        case .year: return "Y"
        }
    }
}

// MARK: - Calendar View Model
class CalendarViewModel: ObservableObject {
    @Published var currentEthiopianDate: EthiopianDate
    @Published var selectedDate: EthiopianDate?
    @Published var viewMode: CalendarViewMode = .month
    @Published var showingDateDetails = false
    @Published var showingViewModePicker = false
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        self.currentEthiopianDate = EthiopianCalendar.getCurrentEthiopianDate()
        self.selectedDate = currentEthiopianDate
        
        // Update current date every minute
        Timer.publish(every: 60, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.currentEthiopianDate = EthiopianCalendar.getCurrentEthiopianDate()
            }
            .store(in: &cancellables)
    }
    
    // MARK: - Navigation Methods
    
    func navigateToToday() {
        let today = EthiopianCalendar.getCurrentEthiopianDate()
        currentEthiopianDate = today
        selectedDate = today
    }
    
    func navigateToNextMonth() {
        if currentEthiopianDate.month == 13 {
            currentEthiopianDate = EthiopianDate(year: currentEthiopianDate.year + 1, month: 1, day: 1)
        } else {
            currentEthiopianDate = EthiopianDate(year: currentEthiopianDate.year, month: currentEthiopianDate.month + 1, day: 1)
        }
    }
    
    func navigateToPreviousMonth() {
        if currentEthiopianDate.month == 1 {
            currentEthiopianDate = EthiopianDate(year: currentEthiopianDate.year - 1, month: 13, day: 1)
        } else {
            currentEthiopianDate = EthiopianDate(year: currentEthiopianDate.year, month: currentEthiopianDate.month - 1, day: 1)
        }
    }
    
    func navigateToNextDay() {
        guard let selected = selectedDate else { return }
        let gregorianDate = EthiopianCalendar.ethiopianToGregorian(selected)
        let calendar = Calendar(identifier: .gregorian)
        if let nextDay = calendar.date(byAdding: .day, value: 1, to: gregorianDate) {
            selectedDate = EthiopianCalendar.gregorianToEthiopian(nextDay)
        }
    }
    
    func navigateToPreviousDay() {
        guard let selected = selectedDate else { return }
        let gregorianDate = EthiopianCalendar.ethiopianToGregorian(selected)
        let calendar = Calendar(identifier: .gregorian)
        if let previousDay = calendar.date(byAdding: .day, value: -1, to: gregorianDate) {
            selectedDate = EthiopianCalendar.gregorianToEthiopian(previousDay)
        }
    }
    
    func navigateToNextWeek() {
        guard let selected = selectedDate else { return }
        let gregorianDate = EthiopianCalendar.ethiopianToGregorian(selected)
        let calendar = Calendar(identifier: .gregorian)
        if let nextWeek = calendar.date(byAdding: .weekOfYear, value: 1, to: gregorianDate) {
            selectedDate = EthiopianCalendar.gregorianToEthiopian(nextWeek)
        }
    }
    
    func navigateToPreviousWeek() {
        guard let selected = selectedDate else { return }
        let gregorianDate = EthiopianCalendar.ethiopianToGregorian(selected)
        let calendar = Calendar(identifier: .gregorian)
        if let previousWeek = calendar.date(byAdding: .weekOfYear, value: -1, to: gregorianDate) {
            selectedDate = EthiopianCalendar.gregorianToEthiopian(previousWeek)
        }
    }
    
    func navigateToNextYear() {
        currentEthiopianDate = EthiopianDate(year: currentEthiopianDate.year + 1, month: currentEthiopianDate.month, day: 1)
    }
    
    func navigateToPreviousYear() {
        currentEthiopianDate = EthiopianDate(year: currentEthiopianDate.year - 1, month: currentEthiopianDate.month, day: 1)
    }
    
    // MARK: - Helper Methods
    
    func selectDate(_ date: EthiopianDate) {
        selectedDate = date
        currentEthiopianDate = date
        viewMode = .day
    }
    
    func isToday(_ date: EthiopianDate) -> Bool {
        let today = EthiopianCalendar.getCurrentEthiopianDate()
        return date == today
    }
    
    func isSelected(_ date: EthiopianDate) -> Bool {
        return date == selectedDate
    }
    
    func getMonthDays() -> [EthiopianDate?] {
        let daysInMonth = EthiopianCalendar.daysInMonth(currentEthiopianDate.month, year: currentEthiopianDate.year)
        let firstDayOfMonth = EthiopianDate(year: currentEthiopianDate.year, month: currentEthiopianDate.month, day: 1)
        let startingDayOfWeek = EthiopianCalendar.dayOfWeek(for: firstDayOfMonth)
        
        var days: [EthiopianDate?] = []
        
        // Add empty cells for days before the first day of the month
        for _ in 0..<startingDayOfWeek {
            days.append(nil)
        }
        
        // Add all days of the month
        for day in 1...daysInMonth {
            days.append(EthiopianDate(year: currentEthiopianDate.year, month: currentEthiopianDate.month, day: day))
        }
        
        // Add empty cells to complete the grid (6 rows × 7 days = 42 cells)
        while days.count < 42 {
            days.append(nil)
        }
        
        return days
    }
    
    func getWeekDays() -> [EthiopianDate] {
        guard let selected = selectedDate else { return [] }
        
        let gregorianDate = EthiopianCalendar.ethiopianToGregorian(selected)
        let calendar = Calendar(identifier: .gregorian)
        
        guard let weekInterval = calendar.dateInterval(of: .weekOfYear, for: gregorianDate) else { return [] }
        
        var weekDays: [EthiopianDate] = []
        var currentDate = weekInterval.start
        
        for _ in 0..<7 {
            weekDays.append(EthiopianCalendar.gregorianToEthiopian(currentDate))
            currentDate = calendar.date(byAdding: .day, value: 1, to: currentDate) ?? currentDate
        }
        
        return weekDays
    }
    
    func getYearMonths() -> [EthiopianDate] {
        var months: [EthiopianDate] = []
        for month in 1...13 {
            months.append(EthiopianDate(year: currentEthiopianDate.year, month: month, day: 1))
        }
        return months
    }
}
