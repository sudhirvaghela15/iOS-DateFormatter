//
//  Date+Ext.swift
//  QuotesApp
//
//  Created by sudhir on 23/10/22.
//

import Foundation

/// for convert string formate date to date
public class DateBuilder: DateConfiguration {
    public typealias builderClosure = (DateBuilder) -> ()
    public init(builderClosure: builderClosure) {
        super.init()
        builderClosure(self)
    }
}
// MARK: - Date factory helper
@requires_stored_property_inits
public class DateConfiguration {
    public var inputDateString: String?
    public var inputDateFormat: DateFormate = DateFormate.isoDate
    public var outputDateFormat: DateFormate = DateFormate.localTimeWithNoon
    public var outputTimeZone: TimeZone = .current
    public var inputTimeZone: TimeZone = .current
    // local
    public var outputLocale: String = Locale.current.identifier
    public var inputLocale: String = Locale.current.identifier
    // cal
    public var inputCalenderIdentifier: Calendar.Identifier = .gregorian
    public var outputCalenderIdentifier: Calendar.Identifier = .gregorian
}
// MARK: - Date factory
open class DateFactory {
    private(set) var inputDateString: String
    private(set) var inputDateFormat: String
    private(set) var outputDateFormat: String
    private(set) var inputCalenderIdentifier: Calendar.Identifier
    private(set) var outputCalenderIdentifier: Calendar.Identifier
    private(set) var inputLocale: String = Locale.current.identifier
    private(set) var outputLocale: String = Locale.current.identifier
    private(set) var outputTimeZone: TimeZone = .current
    private(set) var inputTimeZone: TimeZone = .current
    
    public init(builder: DateBuilder) {
        self.inputDateString = builder.inputDateString ?? ""
        self.inputDateFormat = builder.inputDateFormat.stringFormat
        self.outputDateFormat = builder.outputDateFormat.stringFormat
        self.inputCalenderIdentifier = builder.inputCalenderIdentifier
        self.outputCalenderIdentifier = builder.outputCalenderIdentifier
        self.inputLocale = builder.inputLocale
        self.outputLocale = builder.outputLocale
        self.outputTimeZone = builder.outputTimeZone
        self.inputTimeZone = builder.inputTimeZone
    }
    // MARK: - Build date
    @discardableResult
    public func build() -> String {
        let dateFormatter = DateFormatter()
            dateFormatter.calendar = Calendar(identifier: inputCalenderIdentifier)
            dateFormatter.dateFormat = self.inputDateFormat
            let localeIdentifier = Locale(identifier: inputLocale)
            dateFormatter.locale = localeIdentifier
            dateFormatter.timeZone =  self.inputTimeZone
        guard let date = dateFormatter.date(from: self.inputDateString) else {
            return ""
        }
        // output date with calender
            dateFormatter.calendar = Calendar(identifier: outputCalenderIdentifier)
            dateFormatter.dateFormat = outputDateFormat
            dateFormatter.locale = Locale(identifier: outputLocale)
            dateFormatter.timeZone = outputTimeZone
        let newDate = dateFormatter.string(from: date)
        return newDate
    }
}
