//
//  EthiopianCalendar.swift
//  zemen
//
//  Created by Leul Ayalew on 25/08/2025.
//

import Foundation

// MARK: - Ethiopian Calendar Model
struct EthiopianDate {
    let year: Int
    let month: Int
    let day: Int
    
    var monthName: String {
        EthiopianCalendar.monthNames[month - 1]
    }
    
    var isValid: Bool {
        guard month >= 1 && month <= 13 else { return false }
        guard day >= 1 else { return false }
        
        if month <= 12 {
            return day <= 30
        } else {
            // Pagume month - check if it's a leap year
            let isLeapYear = EthiopianCalendar.isLeapYear(year)
            return day <= (isLeapYear ? 6 : 5)
        }
    }
}

// MARK: - Ethiopian Holiday
struct EthiopianHoliday {
    let name: String
    let month: Int
    let day: Int
    let type: HolidayType
    let description: String
    
    enum HolidayType {
        case religious
        case national
        case cultural
    }
}

// MARK: - Ethiopian Calendar Utilities
class EthiopianCalendar {
    
    // Ethiopian month names
    static let monthNames = [
        "መስከረም", // Meskerem
        "ጥቅምት",   // Tikimt
        "ህዳር",    // Hidar
        "ታህሳስ",   // Tahsas
        "ጥር",     // Tir
        "የካቲት",   // Yekatit
        "መጋቢት",   // Megabit
        "ሚያዝያ",   // Miazia
        "ግንቦት",   // Ginbot
        "ሰኔ",     // Sene
        "ሐምሌ",    // Hamle
        "ነሐሴ",    // Nehase
        "ጳጉሜ"     // Pagume
    ]
    
    // English transliterations
    static let monthNamesEn = [
        "Meskerem", "Tikimt", "Hidar", "Tahsas", "Tir", "Yekatit",
        "Megabit", "Miazia", "Ginbot", "Sene", "Hamle", "Nehase", "Pagume"
    ]
    
    // Day names in Amharic
    static let dayNames = ["እሑድ", "ሰኞ", "ማክሰኞ", "ረቡዕ", "ሐሙስ", "ዓርብ", "ቅዳሜ"]
    static let dayNamesEn = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
    
    // Ethiopian New Year starts on September 11 (or 12 in leap years)
    private static let epochDifference = 1723856 // Julian day number difference
    
    // MARK: - Date Conversion Methods
    
    static func isLeapYear(_ year: Int) -> Bool {
        return (year % 4) == 3
    }
    
    static func daysInMonth(_ month: Int, year: Int) -> Int {
        if month <= 12 {
            return 30
        } else {
            return isLeapYear(year) ? 6 : 5
        }
    }
    
    static func gregorianToEthiopian(_ date: Date) -> EthiopianDate {
        let calendar = Calendar(identifier: .gregorian)
        let components = calendar.dateComponents([.year, .month, .day], from: date)
        
        guard let year = components.year,
              let month = components.month,
              let day = components.day else {
            return EthiopianDate(year: 2016, month: 1, day: 1) // Default fallback
        }
        
        // Convert to Julian day number
        let a = (14 - month) / 12
        let y = year - a
        let m = month + 12 * a - 3
        
        let jdn = day + (153 * m + 2) / 5 + 365 * y + y / 4 - y / 100 + y / 400 + 1721119
        
        // Convert Julian day to Ethiopian date
        let r = (jdn - epochDifference) % 1461
        let n = (r % 365) + 365 * (r / 1460)
        
        let ethYear = (jdn - epochDifference) / 1461 * 4 + r / 365 - r / 1460
        let ethMonth = n / 30 + 1
        let ethDay = n % 30 + 1
        
        return EthiopianDate(year: ethYear, month: ethMonth, day: ethDay)
    }
    
    static func ethiopianToGregorian(_ ethDate: EthiopianDate) -> Date {
        // Calculate Julian day number from Ethiopian date
        let totalDays = (ethDate.year - 1) * 365 + ethDate.year / 4 + (ethDate.month - 1) * 30 + ethDate.day
        let jdn = totalDays + epochDifference
        
        // Convert Julian day to Gregorian
        let a = jdn + 32044
        let b = (4 * a + 3) / 146097
        let c = a - (146097 * b) / 4
        let d = (4 * c + 3) / 1461
        let e = c - (1461 * d) / 4
        let m = (5 * e + 2) / 153
        
        let day = e - (153 * m + 2) / 5 + 1
        let month = m + 3 - 12 * (m / 10)
        let year = 100 * b + d - 4800 + m / 10
        
        let calendar = Calendar(identifier: .gregorian)
        return calendar.date(from: DateComponents(year: year, month: month, day: day)) ?? Date()
    }
    
    static func getCurrentEthiopianDate() -> EthiopianDate {
        return gregorianToEthiopian(Date())
    }
    
    static func dayOfWeek(for ethDate: EthiopianDate) -> Int {
        let gregDate = ethiopianToGregorian(ethDate)
        let calendar = Calendar(identifier: .gregorian)
        return calendar.component(.weekday, from: gregDate) - 1 // 0-6 where 0 is Sunday
    }
    
    // MARK: - Ethiopian Holidays
    
    static let holidays: [EthiopianHoliday] = [
        // National Holidays
        EthiopianHoliday(name: "Ethiopian New Year", month: 1, day: 1, type: .national, description: "እንቁጣጣሽ - Enkutatash"),
        EthiopianHoliday(name: "Finding of True Cross", month: 1, day: 17, type: .religious, description: "መስቀል - Meskel"),
        EthiopianHoliday(name: "Epiphany", month: 5, day: 11, type: .religious, description: "ጥምቀት - Timkat"),
        EthiopianHoliday(name: "Victory of Adwa", month: 6, day: 23, type: .national, description: "የዓድዋ ድል አመት"),
        EthiopianHoliday(name: "Good Friday", month: 8, day: 12, type: .religious, description: "ስቅለት - Siklet"),
        EthiopianHoliday(name: "Easter", month: 8, day: 14, type: .religious, description: "ፋሲካ - Fasika"),
        
        // Cultural Observances
        EthiopianHoliday(name: "St. Michael", month: 1, day: 12, type: .religious, description: "ቅዱስ ሚካኤል"),
        EthiopianHoliday(name: "St. Gabriel", month: 3, day: 19, type: .religious, description: "ቅዱስ ገብርኤል"),
        EthiopianHoliday(name: "St. Mary", month: 6, day: 16, type: .religious, description: "ቅድስት ማርያም"),
        EthiopianHoliday(name: "St. George", month: 8, day: 23, type: .religious, description: "ቅዱስ ጊዮርጊስ"),
    ]
    
    static func getHolidays(for month: Int) -> [EthiopianHoliday] {
        return holidays.filter { $0.month == month }
    }
    
    static func getHoliday(for ethDate: EthiopianDate) -> EthiopianHoliday? {
        return holidays.first { $0.month == ethDate.month && $0.day == ethDate.day }
    }
    
    // MARK: - Navigation Methods
    
    static func previousMonth(_ date: EthiopianDate) -> EthiopianDate {
        if date.month == 1 {
            return EthiopianDate(year: date.year - 1, month: 13, day: 1)
        } else {
            return EthiopianDate(year: date.year, month: date.month - 1, day: 1)
        }
    }
    
    static func nextMonth(_ date: EthiopianDate) -> EthiopianDate {
        if date.month == 13 {
            return EthiopianDate(year: date.year + 1, month: 1, day: 1)
        } else {
            return EthiopianDate(year: date.year, month: date.month + 1, day: 1)
        }
    }
}

// MARK: - Extensions
extension EthiopianDate: Equatable {
    static func == (lhs: EthiopianDate, rhs: EthiopianDate) -> Bool {
        return lhs.year == rhs.year && lhs.month == rhs.month && lhs.day == rhs.day
    }
}

extension EthiopianDate: CustomStringConvertible {
    var description: String {
        return "\(day) \(monthName) \(year)"
    }
}
