import Chargebee
import Testing

@Suite struct `Chargebee.Site Tests` {}

extension `Chargebee.Site Tests` {
    @Test(arguments: ["example-test", ""])
    func `a site made from a string is written as that string`(text: Swift.String) {
        let site = Chargebee.Site(text)

        #expect(site.description == text)
        #expect(site == Chargebee.Site(rawValue: text))
    }
}
