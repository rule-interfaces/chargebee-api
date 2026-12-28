public import Chargebee_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Chargebee.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var apiErrorCode: Swift.String?
        public var type: Swift.String?
        public var param: Swift.String?
        public var message: Swift.String?

        public init(apiErrorCode: Swift.String? = nil, type: Swift.String? = nil, param: Swift.String? = nil, message: Swift.String? = nil) {
            self.apiErrorCode = apiErrorCode
            self.type = type
            self.param = param
            self.message = message
        }
    }
}
