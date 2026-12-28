import Byte
public import Chargebee_Types_1
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Chargebee.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Chargebee.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Chargebee.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Chargebee.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Chargebee.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Chargebee.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.apiErrorCode, kind: explanation?.type, parameter: explanation?.param, reason: explanation?.message)
    }

    public func serialize(_ output: Chargebee.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let kind, let parameter, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || kind != nil || parameter != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Chargebee.Failure.Explanation.coder.serialize(
                Chargebee.Failure.Explanation(apiErrorCode: code, type: kind, param: parameter, message: reason),
                into: &text
            )
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Chargebee.Failure.Refusal: Swift.Equatable {}
extension Chargebee.Failure.Refusal: Swift.Hashable {}
