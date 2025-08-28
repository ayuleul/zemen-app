//
//  zemenApp.swift
//  zemen
//
//  Created by Leul Ayalew on 25/08/2025.
//

import SwiftUI

@main
struct zemenApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
}

class AppDelegate: NSObject, NSApplicationDelegate, NSWindowDelegate {
    var statusItem: NSStatusItem?
    var popover: NSPopover?
    var timer: Timer?
    var calendarWindow: NSWindow?
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        // Hide the dock icon
        NSApp.setActivationPolicy(.accessory)
        
        // Create status item
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        
        if let button = statusItem?.button {
            button.title = getTodayDateString()
            button.action = #selector(togglePopover)
            button.target = self
        }
        
        // Create popover
        popover = NSPopover()
        popover?.contentSize = NSSize(width: 320, height: 0) // Dynamic height
        popover?.behavior = .transient
        popover?.contentViewController = NSHostingController(rootView: DateDetailsView())
        
        // Update date every minute
        timer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { _ in
            self.updateDateDisplay()
        }
        
        // Listen for calendar window open notification
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(openCalendarWindow),
            name: NSNotification.Name("OpenCalendarWindow"),
            object: nil
        )
    }
    
    @objc func togglePopover() {
        if let button = statusItem?.button {
            if popover?.isShown == true {
                popover?.performClose(nil)
            } else {
                // Reset the view state before showing
                NotificationCenter.default.post(name: NSNotification.Name("ResetDateDetailsView"), object: nil)
                popover?.show(relativeTo: button.bounds, of: button, preferredEdge: NSRectEdge.minY)
                popover?.contentViewController?.view.window?.makeKey()
            }
        }
    }
    
    func updateDateDisplay() {
        if let button = statusItem?.button {
            button.title = getTodayDateString()
        }
    }
    
    func getTodayDateString() -> String {
        let ethiopianDate = EthiopianCalendar.getCurrentEthiopianDate()
        
        return "\(ethiopianDate.day) \(ethiopianDate.monthName) \(ethiopianDate.year)"
    }
    
    @objc func openCalendarWindow() {
        print("openCalendarWindow called")
        
        // Ensure we're on the main thread
        if !Thread.isMainThread {
            DispatchQueue.main.async {
                self.openCalendarWindow()
            }
            return
        }
        
        // Close existing window if open
        if let existingWindow = self.calendarWindow {
            existingWindow.close()
            self.calendarWindow = nil
        }
        
        // Create and show the main calendar window
        let windowRect = NSRect(x: 0, y: 0, width: 900, height: 700)
        let window = NSWindow(
            contentRect: windowRect,
            styleMask: [.titled, .closable, .miniaturizable, .resizable],
            backing: .buffered,
            defer: false
        )
        
        window.title = "ዘመን Ethiopian Calendar"
        window.center()
        window.setFrameAutosaveName("Main Calendar Window")
        window.minSize = NSSize(width: 600, height: 500)
        
        // Set window delegate to handle closing
        window.delegate = self
        
        // Create the calendar view first
        let calendarView = ContentView()
        let hostingController = NSHostingController(rootView: calendarView)
        window.contentViewController = hostingController
        
        // Store the window reference
        self.calendarWindow = window
        
        // Change app policy to show in dock when calendar is open
        NSApp.setActivationPolicy(.regular)
        
        // Small delay to ensure window is ready
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            // Make window visible and bring to front
            window.makeKeyAndOrderFront(nil)
            window.orderFrontRegardless()
            NSApp.activate(ignoringOtherApps: true)
            
            print("Calendar window created and shown with size: \(window.frame)")
        }
    }
    
    // MARK: - NSWindowDelegate
    
    func windowWillClose(_ notification: Notification) {
        if notification.object as? NSWindow === calendarWindow {
            calendarWindow = nil
            // Hide from dock again when calendar is closed
            NSApp.setActivationPolicy(.accessory)
        }
    }
}
