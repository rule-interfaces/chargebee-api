public import Chargebee

extension Chargebee.API {
    public enum Laws {}
}

extension Chargebee.API.Laws {
    public static func reads(_ call: Chargebee.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Chargebee.API.router)
    }
}
