import Chargebee
import Testing

@Suite struct `Chargebee.Key Tests` {}

extension `Chargebee.Key Tests` {
    @Test(arguments: ["example-key", ""])
    func `a key made from a string is written as that string`(text: Swift.String) {
        let key = Chargebee.Key(text)

        #expect(key.description == text)
        #expect(key == Chargebee.Key(rawValue: text))
    }
}
