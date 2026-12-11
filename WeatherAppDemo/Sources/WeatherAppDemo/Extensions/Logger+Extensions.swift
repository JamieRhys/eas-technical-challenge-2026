//
//  Logger+Extensions.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 27/09/2026.
//

import Foundation
import OSLog

public extension Logger {
    private static var subsystem = Bundle.main.bundleIdentifier!
    
    /// Logs the view cycles like a view that appeared.
    static let viewcycle = Logger(subsystem: subsystem, category: "viewcycle")
    
    /// All logs related to tracking and analytics
    static let statistics = Logger(subsystem: subsystem, category: "statistics")
    
    func debug(_ message: String, function: String = #function, file: String = #fileID, line: Int = #line) {
#if DEBUG
        self.log(level: .debug, "[\(Date().formatted(date: .abbreviated, time: .standard)) | \(file) - \(function):\(line)] DEBUG: \(message, privacy: .public)")
#else
        self.log(level: .debug, "[DEBUG] \(message)")
#endif
    }
    
    func info(_ message: String, function: String = #function, file: String = #fileID, line: Int = #line) {
#if DEBUG
        self.log(level: .info, "[\(Date().formatted(date: .abbreviated, time: .standard)) | \(file) - \(function):\(line)] INFO: \(message, privacy: .public)")
#else
        self.log(level: .info, "[INFO] \(message)")
#endif
    }
    
    func error(_ message: String, function: String = #function, file: String = #fileID, line: Int = #line) {
#if DEBUG
        self.log(level: .error, "[\(Date().formatted(date: .abbreviated, time: .standard)) | \(file) - \(function):\(line)] ERROR: \(message, privacy: .public)")
#else
        self.log(level: .error, "[ERROR] \(message)")
#endif
    }
    
    func warning(_ message: String, function: String = #function, file: String = #fileID, line: Int = #line) {
#if DEBUG
        self.warning("[\(Date().formatted(date: .abbreviated, time: .standard)) | \(file) - \(function):\(line)] WARNING: \(message, privacy: .public)")
#else
        self.log(level: .error, "[WARNING] \(message)")
#endif
    }
}
