public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvanceInvoiceSchedule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var scheduleType: Chargebee.AdvanceInvoiceSchedule.ScheduleType?
        public var fixedIntervalSchedule: Chargebee.AdvanceInvoiceSchedule.FixedIntervalSchedule?
        public var specificDatesSchedule: Chargebee.AdvanceInvoiceSchedule.SpecificDatesSchedule?

        public init(
            id: String,
            scheduleType: Chargebee.AdvanceInvoiceSchedule.ScheduleType? = nil,
            fixedIntervalSchedule: Chargebee.AdvanceInvoiceSchedule.FixedIntervalSchedule? = nil,
            specificDatesSchedule: Chargebee.AdvanceInvoiceSchedule.SpecificDatesSchedule? = nil
        ) {
            self.id = id
            self.scheduleType = scheduleType
            self.fixedIntervalSchedule = fixedIntervalSchedule
            self.specificDatesSchedule = specificDatesSchedule
        }
    }
}

extension Chargebee.AdvanceInvoiceSchedule.ScheduleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed_intervals": .fixedIntervals
            case "specific_dates": .specificDates
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedIntervals: "fixed_intervals"
        case .specificDates: "specific_dates"
        case .other(let value): value
        }
    }
}

extension Chargebee.AdvanceInvoiceSchedule.FixedIntervalSchedule.EndScheduleOn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "after_number_of_intervals": .afterNumberOfIntervals
            case "specific_date": .specificDate
            case "subscription_end": .subscriptionEnd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .afterNumberOfIntervals: "after_number_of_intervals"
        case .specificDate: "specific_date"
        case .subscriptionEnd: "subscription_end"
        case .other(let value): value
        }
    }
}

extension Chargebee.AdvanceInvoiceSchedule.FixedIntervalSchedule {
    public enum EndScheduleOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case afterNumberOfIntervals
        case specificDate
        case subscriptionEnd
        case other(String)
    }
}

extension Chargebee.AdvanceInvoiceSchedule {
    public enum ScheduleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedIntervals
        case specificDates
        case other(String)
    }
}

extension Chargebee.AdvanceInvoiceSchedule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FixedIntervalSchedule: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var endScheduleOn: Chargebee.AdvanceInvoiceSchedule.FixedIntervalSchedule.EndScheduleOn?
        public var numberOfOccurrences: Int32?
        public var daysBeforeRenewal: Int32?
        public var endDate: Int64?
        public var termsToCharge: Int32?

        public init(
            createdAt: Int64,
            endScheduleOn: Chargebee.AdvanceInvoiceSchedule.FixedIntervalSchedule.EndScheduleOn? = nil,
            numberOfOccurrences: Int32? = nil,
            daysBeforeRenewal: Int32? = nil,
            endDate: Int64? = nil,
            termsToCharge: Int32? = nil
        ) {
            self.createdAt = createdAt
            self.endScheduleOn = endScheduleOn
            self.numberOfOccurrences = numberOfOccurrences
            self.daysBeforeRenewal = daysBeforeRenewal
            self.endDate = endDate
            self.termsToCharge = termsToCharge
        }
    }
}

extension Chargebee.AdvanceInvoiceSchedule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpecificDatesSchedule: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var termsToCharge: Int32?
        public var date: Int64?

        public init(createdAt: Int64, termsToCharge: Int32? = nil, date: Int64? = nil) {
            self.createdAt = createdAt
            self.termsToCharge = termsToCharge
            self.date = date
        }
    }
}
