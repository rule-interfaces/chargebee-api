public import Chargebee_Types_1

extension Chargebee {
    @frozen public struct Site: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension Chargebee.Site: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension Chargebee.Site: LosslessStringConvertible {
    public init(_ description: Swift.String) {
        self.init(rawValue: description)
    }

    public var description: Swift.String { rawValue }
}
