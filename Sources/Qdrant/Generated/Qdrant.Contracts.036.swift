public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Qdrant_Types

extension QdrantContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Healthz: Healthz.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Qdrant.Failure) -> String
        }
    }
}

extension QdrantContracts.API.Healthz: HTTP.Interface {}

extension QdrantContracts.API.Healthz.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "healthz"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Qdrant.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Qdrant.Failure.refusal)
    }
}
