//
//  ContentView.swift
//  zemen
//
//  Created by Leul Ayalew on 25/08/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CalendarViewModel()
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.verticalSizeClass) private var verticalSizeClass
    
    private var isCompact: Bool {
        horizontalSizeClass == .compact || verticalSizeClass == .compact
    }
    
    var body: some View {
            ZStack {
                // Background gradient
                EthiopianGradients.skyGradient
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header with title and toolbar
                    HStack {
                        Text("Zemen")
                            .font(.system(size: 24, weight: .bold, design: .default))
                            .foregroundColor(.white)
                        
                        // Toolbar buttons
                        toolbarButtons

                        Spacer()
                    }
                    .padding()
                    .padding(.top, 20)
                    
                    // Main content
                    if isCompact {
                        // Mobile layout
                        compactLayout
                    } else {
                        // Desktop layout
                        regularLayout
                    }
                }
            }

    }
    
    // MARK: - Compact Layout (Mobile)
    
    private var compactLayout: some View {
        VStack(spacing: 0) {
            // Mobile header with toolbar
            mobileHeader
            
            // Main calendar view - full screen
            calendarContent
                .transition(.slide)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.calendarBackground)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    private var mobileHeader: some View {
        VStack(spacing: 12) {
            // Current date and navigation
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(viewModel.currentEthiopianDate.description)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.calendarText)
                    
                    Text(Date().formatted(.dateTime.month(.wide).day().year()))
                        .font(.subheadline)
                        .foregroundColor(.calendarSecondary)
                }
                
                Spacer()
                
                // Navigation arrows
                HStack(spacing: 8) {
                    Button(action: {
                        switch viewModel.viewMode {
                        case .day: viewModel.navigateToPreviousDay()
                        case .week: viewModel.navigateToPreviousWeek()
                        case .month: viewModel.navigateToPreviousMonth()
                        case .year: viewModel.navigateToPreviousYear()
                        }
                    }) {
                        Image(systemName: "chevron.left")
                            .font(.title3)
                            .foregroundColor(.calendarText)
                            .frame(width: 32, height: 32)
                            .background(Color.calendarCard.opacity(0.5))
                            .cornerRadius(16)
                    }
                    
                    Button(action: {
                        switch viewModel.viewMode {
                        case .day: viewModel.navigateToNextDay()
                        case .week: viewModel.navigateToNextWeek()
                        case .month: viewModel.navigateToNextMonth()
                        case .year: viewModel.navigateToNextYear()
                        }
                    }) {
                        Image(systemName: "chevron.right")
                            .font(.title3)
                            .foregroundColor(.calendarText)
                            .frame(width: 32, height: 32)
                            .background(Color.calendarCard.opacity(0.5))
                            .cornerRadius(16)
                    }
                }
            }
            
            // Quick actions row
            HStack(spacing: 12) {
                // Create button
                // Button(action: {
                //     // TODO: Add event creation
                // }) {
                //     HStack(spacing: 6) {
                //         Image(systemName: "plus")
                //             .font(.caption)
                //         Text("Create")
                //             .font(.caption)
                //             .fontWeight(.medium)
                //     }
                //     .padding(.horizontal, 12)
                //     .padding(.vertical, 6)
                //     .background(Color.ethiopianGreen.opacity(0.1))
                //     .foregroundColor(.ethiopianGreen)
                //     .cornerRadius(12)
                // }
                
                // Today button (mobile)
                Button(action: viewModel.navigateToToday) {
                    Text("Today")
                        .font(.caption)
                        .fontWeight(.medium)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.ethiopianGreen.opacity(0.2))
                        .foregroundColor(.ethiopianGreen)
                        .cornerRadius(12)
                }
                
                // View mode picker (mobile)
                Button(action: {
                    viewModel.showingViewModePicker = true
                }) {
                    HStack(spacing: 4) {
                        Text(viewModel.viewMode.title)
                            .font(.caption)
                            .fontWeight(.medium)
                        Image(systemName: "chevron.down")
                            .font(.caption2)
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .frame(minWidth: 80)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
                }
                .buttonStyle(PlainButtonStyle())
                
                // Quick info
                if let holiday = EthiopianCalendar.getHolidays(for: viewModel.currentEthiopianDate.month).first {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .font(.caption2)
                            .foregroundColor(.ethiopianGold)
                        Text(holiday.name)
                            .font(.caption)
                            .foregroundColor(.calendarSecondary)
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.ethiopianGold.opacity(0.1))
                    .cornerRadius(8)
                }
                
                Spacer()
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.calendarCard)
        .overlay(
            Rectangle()
                .frame(height: 1)
                .foregroundColor(.calendarSecondary.opacity(0.3)),
            alignment: .bottom
        )
    }
    
    // MARK: - Regular Layout (Desktop)
    
    private var regularLayout: some View {
        HStack(spacing: 0) {
            // Left sidebar (Google Calendar style)
            VStack(spacing: 16) {
                // Create button (Google Calendar style)
                // Button(action: {
                //     // TODO: Add event creation
                // }) {
                //     HStack {
                //         Image(systemName: "plus")
                //             .font(.headline)
                //         Text("Create")
                //             .font(.subheadline)
                //             .fontWeight(.medium)
                //         Spacer()
                //         Image(systemName: "chevron.down")
                //             .font(.caption)
                //     }
                //     .padding(.horizontal, 16)
                //     .padding(.vertical, 12)
                //     .background(Color.ethiopianGreen.opacity(0.1))
                //     .foregroundColor(.ethiopianGreen)
                //     .cornerRadius(8)
                // }
                // .buttonStyle(PlainButtonStyle())
                
                // Mini calendar (Google Calendar style)
                miniCalendarView
                
                Spacer()
            }
            .frame(width: 280)
            .padding(.horizontal, 16)
            .padding(.vertical, 20)
            .background(Color.calendarCard)
            .overlay(
                Rectangle()
                    .frame(width: 1)
                    .foregroundColor(.calendarSecondary.opacity(0.3)),
                alignment: .trailing
            )
            
            // Main content area - full screen
            VStack(spacing: 0) {
                // Header with navigation (Google Calendar style)
                // calendarHeader
                
                // Calendar content - full screen
                calendarContent
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.calendarBackground)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.calendarBackground)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - Components
    
    @ViewBuilder
    private var calendarContent: some View {
        switch viewModel.viewMode {
        case .day:
            DayView(viewModel: viewModel)
                .transition(.asymmetric(insertion: .move(edge: .leading), removal: .move(edge: .trailing)))
        case .week:
            WeekView(viewModel: viewModel)
                .transition(.asymmetric(insertion: .move(edge: .bottom), removal: .move(edge: .top)))
        case .month:
            MonthView(viewModel: viewModel)
                .transition(.asymmetric(insertion: .move(edge: .trailing), removal: .move(edge: .leading)))
        case .year:
            YearView(viewModel: viewModel)
                .transition(.asymmetric(insertion: .move(edge: .top), removal: .move(edge: .bottom)))
        }
    }
    
    // MARK: - Toolbar Components
    
    private var toolbarButtons: some View {
        HStack(spacing: 12) {
            // Today button
            Button(action: viewModel.navigateToToday) {
                Text("Today")
                    .font(isCompact ? .caption : .subheadline)
                    .fontWeight(.medium)
                    .padding(.horizontal, isCompact ? 8 : 12)
                    .padding(.vertical, isCompact ? 4 : 6)
                    .background(Color.ethiopianGreen.opacity(0.2))
                    .foregroundColor(.ethiopianGreen)
                    .cornerRadius(isCompact ? 12 : 16)
            }
            .buttonStyle(PlainButtonStyle())
            
            // View mode picker
            Button(action: {
                viewModel.showingViewModePicker = true
            }) {
                HStack(spacing: isCompact ? 4 : 6) {
                    Text(viewModel.viewMode.title)
                        .font(isCompact ? .caption : .subheadline)
                        .fontWeight(.medium)
                    Image(systemName: "chevron.down")
                        .font(isCompact ? .caption2 : .caption)
                }
                .padding(.horizontal, isCompact ? 8 : 12)
                .padding(.vertical, isCompact ? 6 : 8)
                .frame(minWidth: isCompact ? 80 : 100)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(isCompact ? 6 : 8)
            }
            .buttonStyle(PlainButtonStyle())
            .popover(isPresented: $viewModel.showingViewModePicker) {
                VStack(spacing: 0) {
                    ForEach([CalendarViewMode.day, .week, .month, .year], id: \.self) { mode in
                        Button(action: { 
                            withAnimation(.easeInOut(duration: 0.3)) {
                                viewModel.viewMode = mode 
                                viewModel.showingViewModePicker = false
                            }
                        }) {
                            HStack {
                                Text(mode.title)
                                Spacer()
                                Text(mode.shortcut)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .background(Color.clear)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                        if mode != .year {
                            Divider()
                        }
                    }
                }
                .padding(.vertical, 8)
                .frame(width: isCompact ? 160 : 200)
            }
        }
    }
    
    // MARK: - Google Calendar Style Components
    
    private var miniCalendarView: some View {
        VStack(spacing: 12) {
            // Month header
            HStack {
                Text(viewModel.currentEthiopianDate.monthName)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(.calendarText)
                
                Spacer()
                
                Text("\(viewModel.currentEthiopianDate.year) ዓ.ም")
                    .font(.subheadline)
                    .foregroundColor(.calendarSecondary)
            }
            
            // Day headers
            HStack(spacing: 0) {
                ForEach(EthiopianCalendar.dayNamesEn, id: \.self) { day in
                    Text(day)
                        .font(.caption2)
                        .fontWeight(.medium)
                        .foregroundColor(.calendarSecondary)
                        .frame(maxWidth: .infinity)
                }
            }
            
            // Calendar grid
            miniCalendarGrid
        }
        .padding(16)
        .background(Color.calendarBackground)
        .cornerRadius(12)
    }
    
    private var calendarHeader: some View {
        HStack {
            // Navigation arrows
            HStack(spacing: 8) {
                Button(action: {
                                            switch viewModel.viewMode {
                        case .day: viewModel.navigateToPreviousDay()
                        case .week: viewModel.navigateToPreviousWeek()
                        case .month: viewModel.navigateToPreviousMonth()
                        case .year: viewModel.navigateToPreviousYear()
                        }
                }) {
                    Image(systemName: "chevron.left")
                        .font(.title3)
                        .foregroundColor(.calendarText)
                        .frame(width: 32, height: 32)
                        .background(Color.calendarCard.opacity(0.5))
                        .cornerRadius(16)
                }
                
                Button(action: {
                                            switch viewModel.viewMode {
                        case .day: viewModel.navigateToNextDay()
                        case .week: viewModel.navigateToNextWeek()
                        case .month: viewModel.navigateToNextMonth()
                        case .year: viewModel.navigateToNextYear()
                        }
                }) {
                    Image(systemName: "chevron.right")
                        .font(.title3)
                        .foregroundColor(.calendarText)
                        .frame(width: 32, height: 32)
                        .background(Color.calendarCard.opacity(0.5))
                        .cornerRadius(16)
                }
            }
            
            Spacer()
            
            // Current period display
            Text(periodDisplayText)
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.calendarText)
            
            Spacer()
            
            // Placeholder for balance
            HStack(spacing: 8) {
                Button(action: {}) {
                    Image(systemName: "magnifyingglass")
                        .font(.title3)
                        .foregroundColor(.calendarSecondary)
                        .frame(width: 32, height: 32)
                        .background(Color.calendarCard.opacity(0.5))
                        .cornerRadius(16)
                }
                
                Button(action: {}) {
                    Image(systemName: "questionmark.circle")
                        .font(.title3)
                        .foregroundColor(.calendarSecondary)
                        .frame(width: 32, height: 32)
                        .background(Color.calendarCard.opacity(0.5))
                        .cornerRadius(16)
                }
                
                Button(action: {}) {
                    Image(systemName: "gearshape")
                        .font(.title3)
                        .foregroundColor(.calendarSecondary)
                        .frame(width: 32, height: 32)
                        .background(Color.calendarCard.opacity(0.5))
                        .cornerRadius(16)
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(Color.calendarCard)
        .overlay(
            Rectangle()
                .frame(height: 1)
                .foregroundColor(.calendarSecondary.opacity(0.3)),
            alignment: .bottom
        )
    }
    
    private var periodDisplayText: String {
        switch viewModel.viewMode {
        case .day:
            return "\(viewModel.currentEthiopianDate.description)"
        case .week:
            return "Week View"
        case .month:
            return "\(viewModel.currentEthiopianDate.monthName) \(viewModel.currentEthiopianDate.year) ዓ.ም"
        case .year:
            return "\(viewModel.currentEthiopianDate.year) ዓ.ም"
        }
    }
    
    private var miniCalendarGrid: some View {
        let monthDays = viewModel.getMonthDays()
        let gridColumns = Array(repeating: GridItem(.flexible()), count: 7)
        
        return LazyVGrid(columns: gridColumns, spacing: 4) {
            ForEach(Array(0..<monthDays.count), id: \.self) { index in
                miniCalendarItem(for: monthDays[index])
            }
        }
    }
    
    @ViewBuilder
    private func miniCalendarItem(for date: EthiopianDate?) -> some View {
        if let date = date {
            let isToday = viewModel.isToday(date)
            let isSelected = viewModel.isSelected(date)
            
            Button(action: {
                viewModel.selectDate(date)
            }) {
                Text("\(date.day)")
                    .font(.caption)
                    .fontWeight(isToday || isSelected ? .semibold : .regular)
                    .foregroundColor(
                        isToday ? .white : 
                        isSelected ? .white : .calendarText
                    )
                    .frame(width: 28, height: 28)
                    .background(
                        Group {
                            if isToday {
                                Circle().fill(Color.ethiopianGreen)
                            } else if isSelected {
                                Circle().fill(Color.blue)
                            } else {
                                Color.clear
                            }
                        }
                    )
            }
            .buttonStyle(PlainButtonStyle())
        } else {
            Text("")
                .frame(width: 28, height: 28)
        }
    }
}






#Preview {
    ContentView()
}

