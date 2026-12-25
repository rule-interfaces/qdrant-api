public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension Qdrant.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Readyz: Readyz.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Qdrant.Failure) -> String
        }
    }
}

extension Qdrant.API.Readyz: HTTP.Interface {}

extension Qdrant.API.Readyz.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "readyz"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Qdrant.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Qdrant.Failure.refusal)
    }
}
