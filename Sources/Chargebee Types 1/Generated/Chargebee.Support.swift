public import Form
public import JSON

extension Chargebee {
    public static func origin(site: String) -> String {
        var address = ""
        address.reserveCapacity(29 + site.utf8.count)
        address += "https://"
        address += site
        address += ".chargebee.com/api/v2"
        return address
    }
}

extension Chargebee {
    public struct Encoded<Value: JSON.Coded & Hashable & Sendable>: Hashable, Sendable {
        public var value: Value

        public init(_ value: Value) { self.value = value }
    }
}

extension Chargebee.Encoded: Form.Coded {
    public struct Fields: Form.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var fields: Fields { Fields() }
}

extension Chargebee.Encoded.Fields {
    public typealias Input = Form.Node
    public typealias Output = Chargebee.Encoded<Value>
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public var shape: Form.Shape { String.fields.shape }

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Chargebee.Encoded<Value> {
        guard case .value(let text) = input else { throw .shape(path: [], expected: "a text of JSON") }
        do throws(JSON.Error) {
            return .init(try Value(jsonString: text))
        } catch {
            throw .invalid(path: [], value: text, expected: "\(Value.self)")
        }
    }

    public func serialize(_ output: borrowing Chargebee.Encoded<Value>, into buffer: inout Form.Node) throws(Form.Error) {
        var bytes: [UInt8] = []
        do throws(JSON.Error) {
            JSON.Encode.encode(try output.value.json.value, into: &bytes)
        } catch {
            throw .invalid(path: [], value: "\(Value.self)", expected: "a value that has JSON")
        }
        buffer = .value(String(decoding: bytes, as: UTF8.self))
    }
}

extension Chargebee {
    // TRACKING: rule-codes/toolchain-issues#148. Swift 6.4.x crashes on a generic enum with an indirect case in a consumed input.
    public struct Indirect<Value: Hashable & Sendable & JSON.Coded>: Hashable, Sendable, JSON.Coded {
        private var storage: [Value]

        public init(_ value: Value) { storage = [value] }
    }
}

extension Chargebee.Indirect {
    public var value: Value {
        get { storage[0] }
        set { storage[0] = newValue }
    }
}

extension Chargebee.Indirect {
    public struct Codec: JSON.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var coder: Codec { Codec() }
}

extension Chargebee.Indirect.Codec {
    public typealias Input = JSON.Span.Stream
    public typealias Output = Chargebee.Indirect<Value>
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Chargebee.Indirect<Value> { .init(try Value.coder.parse(&input)) }

    public func serialize(_ output: borrowing Chargebee.Indirect<Value>, into buffer: inout [UInt8]) throws(JSON.Error) {
        try Value.coder.serialize(output.value, into: &buffer)
    }
}
