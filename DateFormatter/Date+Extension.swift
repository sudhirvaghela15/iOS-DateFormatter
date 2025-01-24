//
//  Date+Ext.swift
//  QuotesApp
//
//  Created by sudhir on 23/10/22.
//

import Foundation
extension Date {
    /// Converts a date to String using the provided parameters
    /// - Parameter configuration: FormatterConfiguration includes needed configuration parameters
    /// - Returns: The formatted string date
    public func toString(withConfiguration configuration: FormatterConfiguration) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = configuration.format
        let localeIdentifier = configuration.locale
        formatter.locale = Locale.init(identifier: localeIdentifier)
        formatter.timeZone = configuration.timeZone
        return formatter.string(from: self)
    }
}
/// The configuration parameters to use Date toString method
public class FormatterConfiguration {
    public let format: String
    public let locale: String
    public let timeZone: TimeZone
    
    /// Initialization of FormatterConfiguration
    /// - Parameters:
    ///   - format: The desired string format to convert the date to. e.g. "EEEE, MMM d, yyyy"
    ///   - locale: The desired locale to use when formatting the date. Look for the identifiers given by 'NSLocale.availableLocaleIdentifiers'. The default value is 'en'.
    ///   - timezone: The desired tiezone to use when formmating the date. The default value is the system's timezone
    public init(format: DateFormate, locale: String = "en", timeZone: TimeZone = TimeZone.current) {
        self.format = format.stringFormat
        self.locale = locale
        self.timeZone = timeZone
    }
}
