public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RampInterval: Hashable, Sendable, JSON.Coded {
        public var startingBillingCycle: Int32
        public var endingBillingCycle: Int32?
        public var applyCatalogPrice: Bool?
        public var price: Int64?
        public var priceInDecimal: String?

        public init(startingBillingCycle: Int32, endingBillingCycle: Int32? = nil, applyCatalogPrice: Bool? = nil, price: Int64? = nil, priceInDecimal: String? = nil) {
            self.startingBillingCycle = startingBillingCycle
            self.endingBillingCycle = endingBillingCycle
            self.applyCatalogPrice = applyCatalogPrice
            self.price = price
            self.priceInDecimal = priceInDecimal
        }
    }
}
