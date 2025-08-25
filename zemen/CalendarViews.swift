//
//  CalendarViews.swift
//  zemen
//
//  Created by Leul Ayalew on 25/08/2025.
//

import SwiftUI

// MARK: - Month View
struct MonthView: View {
    @ObservedObject var viewModel: CalendarViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Month header
            monthHeader
            
            // Day names header
            dayNamesHeader
            
            // Calendar grid
            calendarGrid
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    private var monthHeader: some View {
        HStack {
            Button(action: viewModel.navigateToPreviousMonth) {
                Image(systemName: "chevron.left")
                    .font(.title2)
                    .foregroundColor(.ethiopianGreen)
            }
            
            Spacer()
            
            VStack(spacing: 4) {
                Text(viewModel.currentEthiopianDate.monthName)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.calendarText)
                
                Text("\(viewModel.currentEthiopianDate.year) ዓ.ም")
                    .font(.subheadline)
                    .foregroundColor(.calendarSecondary)
            }
            
            Spacer()
            
            Button(action: viewModel.navigateToNextMonth) {
                Image(systemName: "chevron.right")
                    .font(.title2)
                    .foregroundColor(.ethiopianGreen)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
    }
    
    private var dayNamesHeader: some View {
        HStack(spacing: 0) {
            ForEach(Array(0..<7), id: \.self) { index in
                Text(EthiopianCalendar.dayNamesEn[index])
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.calendarSecondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
            }
        }
        .padding(.horizontal, 20)
        .background(Color.calendarCard.opacity(0.3))
    }
    
    private var calendarGrid: some View {
        let monthDays = viewModel.getMonthDays()
        let gridColumns = Array(repeating: GridItem(.flexible()), count: 7)
        
        return LazyVGrid(columns: gridColumns, spacing: 0) {
            ForEach(Array(0..<monthDays.count), id: \.self) { index in
                calendarGridItem(for: monthDays[index])
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
    }
    
    @ViewBuilder
    private func calendarGridItem(for date: EthiopianDate?) -> some View {
        if let date = date {
            DayCell(
                date: date,
                isToday: viewModel.isToday(date),
                isSelected: viewModel.isSelected(date),
                holiday: EthiopianCalendar.getHoliday(for: date)
            ) {
                viewModel.selectDate(date)
            }
        } else {
            Rectangle()
                .fill(Color.clear)
                .frame(height: 60)
        }
    }
}

// MARK: - Week View
struct WeekView: View {
    @ObservedObject var viewModel: CalendarViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Week header
            weekHeader
            
            // Week days
            weekDaysView
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    private var weekHeader: some View {
        HStack {
            Button(action: viewModel.navigateToPreviousWeek) {
                Image(systemName: "chevron.left")
                    .font(.title2)
                    .foregroundColor(.ethiopianGreen)
            }
            
            Spacer()
            
            Text("Week View")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.calendarText)
            
            Spacer()
            
            Button(action: viewModel.navigateToNextWeek) {
                Image(systemName: "chevron.right")
                    .font(.title2)
                    .foregroundColor(.ethiopianGreen)
            }
        }
        .padding()
    }
    
    private var weekDaysView: some View {
        let weekDays = viewModel.getWeekDays()
        
        return HStack(spacing: 12) {
            ForEach(Array(weekDays.enumerated()), id: \.offset) { index, date in
                weekDayItem(for: date)
            }
        }
        .padding(.horizontal)
        .padding(.bottom)
    }
    
    @ViewBuilder
    private func weekDayItem(for date: EthiopianDate) -> some View {
        let dayOfWeek = EthiopianCalendar.dayOfWeek(for: date)
        let dayName = EthiopianCalendar.dayNamesEn[dayOfWeek]
        
        VStack(spacing: 8) {
            Text(dayName)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.calendarSecondary)
            
            DayCell(
                date: date,
                isToday: viewModel.isToday(date),
                isSelected: viewModel.isSelected(date),
                holiday: EthiopianCalendar.getHoliday(for: date),
                isCompact: false
            ) {
                viewModel.selectDate(date)
            }
        }
    }
}

// MARK: - Year View
struct YearView: View {
    @ObservedObject var viewModel: CalendarViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Year header
            yearHeader
            
            // Months grid
            monthsGrid
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    private var yearHeader: some View {
        HStack {
            Button(action: viewModel.navigateToPreviousYear) {
                Image(systemName: "chevron.left")
                    .font(.title2)
                    .foregroundColor(.ethiopianGreen)
            }
            
            Spacer()
            
            Text("\(viewModel.currentEthiopianDate.year) ዓ.ም")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.calendarText)
            
            Spacer()
            
            Button(action: viewModel.navigateToNextYear) {
                Image(systemName: "chevron.right")
                    .font(.title2)
                    .foregroundColor(.ethiopianGreen)
            }
        }
        .padding()
    }
    
    private var monthsGrid: some View {
        let yearMonths = viewModel.getYearMonths()
        let gridColumns = Array(repeating: GridItem(.flexible()), count: 3)
        
        return LazyVGrid(columns: gridColumns, spacing: 16) {
            ForEach(Array(yearMonths.enumerated()), id: \.offset) { index, monthDate in
                monthCardItem(for: monthDate)
            }
        }
        .padding(.horizontal)
        .padding(.bottom)
    }
    
    @ViewBuilder
    private func monthCardItem(for monthDate: EthiopianDate) -> some View {
        let isSelected = monthDate.month == viewModel.currentEthiopianDate.month
        
        MonthCard(
            date: monthDate,
            isSelected: isSelected
        ) {
            viewModel.currentEthiopianDate = monthDate
            viewModel.viewMode = .month
        }
    }
}

// MARK: - Day View
struct DayView: View {
    @ObservedObject var viewModel: CalendarViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Day header
            dayHeader
            
            // Day timeline
            dayTimeline
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    private var dayHeader: some View {
        HStack {
            Button(action: viewModel.navigateToPreviousDay) {
                Image(systemName: "chevron.left")
                    .font(.title2)
                    .foregroundColor(.ethiopianGreen)
            }
            
            Spacer()
            
            VStack(spacing: 4) {
                Text(viewModel.selectedDate?.description ?? viewModel.currentEthiopianDate.description)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.calendarText)
                
                Text(EthiopianCalendar.dayNames[EthiopianCalendar.dayOfWeek(for: viewModel.selectedDate ?? viewModel.currentEthiopianDate)])
                    .font(.subheadline)
                    .foregroundColor(.calendarSecondary)
            }
            
            Spacer()
            
            Button(action: viewModel.navigateToNextDay) {
                Image(systemName: "chevron.right")
                    .font(.title2)
                    .foregroundColor(.ethiopianGreen)
            }
        }
        .padding()
    }
    
    private var dayTimeline: some View {
        ScrollView {
            VStack(spacing: 0) {
                ForEach(6..<22, id: \.self) { hour in
                    HStack {
                        Text("\(hour):00")
                            .font(.caption)
                            .foregroundColor(.calendarSecondary)
                            .frame(width: 50, alignment: .trailing)
                        
                        Rectangle()
                            .fill(Color.calendarSecondary.opacity(0.2))
                            .frame(height: 1)
                    }
                    .frame(height: 60)
                }
            }
            .padding(.horizontal)
        }
    }
}



// MARK: - Day Cell Component
struct DayCell: View {
    let date: EthiopianDate
    let isToday: Bool
    let isSelected: Bool
    let holiday: EthiopianHoliday?
    let isCompact: Bool
    let action: () -> Void
    
    init(date: EthiopianDate, isToday: Bool, isSelected: Bool, holiday: EthiopianHoliday?, isCompact: Bool = true, action: @escaping () -> Void) {
        self.date = date
        self.isToday = isToday
        self.isSelected = isSelected
        self.holiday = holiday
        self.isCompact = isCompact
        self.action = action
    }
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 2) {
                Text("\(date.day)")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(textColor)
                
                if holiday != nil {
                    Circle()
                        .fill(holiday?.type == .religious ? Color.ethiopianRed : Color.ethiopianGold)
                        .frame(width: 4, height: 4)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 60)
            .background(backgroundView)
            .overlay(
                Rectangle()
                    .stroke(Color.calendarSecondary.opacity(0.1), lineWidth: 0.5)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var textColor: Color {
        if isToday {
            return .white
        } else if isSelected {
            return .ethiopianGreen
        } else {
            return .calendarText
        }
    }
    
    @ViewBuilder
    private var backgroundView: some View {
        if isSelected {
            Color.ethiopianGreen.opacity(0.2)
        } else if isToday {
            Color.ethiopianGreen
        } else {
            Color.clear
        }
    }
}

// MARK: - Month Card Component
struct MonthCard: View {
    let date: EthiopianDate
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Text(date.monthName)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                
                Text(EthiopianCalendar.monthNamesEn[date.month - 1])
                    .font(.caption)
                    .foregroundColor(.calendarSecondary)
                
                // Holiday indicator
                if !EthiopianCalendar.getHolidays(for: date.month).isEmpty {
                    HStack(spacing: 2) {
                        ForEach(EthiopianCalendar.getHolidays(for: date.month).prefix(3), id: \.name) { _ in
                            Circle()
                                .fill(Color.ethiopianGold)
                                .frame(width: 4, height: 4)
                        }
                    }
                }
            }
            .foregroundColor(isSelected ? .white : .calendarText)
            .frame(height: 80)
            .frame(maxWidth: .infinity)
            .background(
                Group {
                    if isSelected {
                        EthiopianGradients.selectedGradient
                    } else {
                        Color.clear
                    }
                }
            )
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color.clear : Color.calendarSecondary.opacity(0.3), lineWidth: 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}
