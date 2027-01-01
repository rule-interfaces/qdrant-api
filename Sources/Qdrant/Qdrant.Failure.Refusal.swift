import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON
public import Qdrant_Types

extension Qdrant.Failure {
    @frozen public struct Refusal {
        public init() {}
    }
}

extension Qdrant.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Qdrant.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Qdrant.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var reason: String?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                let explanation = try Qdrant.Failure.Explanation.coder.parse(content.span)
                reason = explanation.status?.error
            } catch {
                reason = nil
            }
        }
        input.content = nil
        return .refused(input.status, reason: reason)
    }

    public func serialize(_ output: Qdrant.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard let reason else {
            buffer.content = nil
            return
        }
        let text: [Byte]
        do throws(JSON.Error) {
            text = try Qdrant.Failure.Explanation.coder.serialize(Qdrant.Failure.Explanation(status: .init(error: reason)))
        } catch {
            throw .unprintable
        }
        buffer.content = text
    }
}

extension Qdrant.Failure.Refusal: Swift.Equatable {}
extension Qdrant.Failure.Refusal: Swift.Hashable {}
