#if HTTPClient
    public import Chargebee
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_7617
    import IETF_RFC_9110

    extension Chargebee {
        public static func origin(of site: Chargebee.Site) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI(Chargebee.origin(site: site.description))
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Chargebee.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let basic: IETF.RFC.`7617`.Basic
            do throws(IETF.RFC.`7617`.Basic.Error) {
                basic = try IETF.RFC.`7617`.Basic(userID: key.description, password: "")
            } catch {
                throw .invalidFieldValue(value: "", reason: "\(error)")
            }
            return
                try client
                .origin(origin)
                .basic(basic)
        }
    }
#endif
