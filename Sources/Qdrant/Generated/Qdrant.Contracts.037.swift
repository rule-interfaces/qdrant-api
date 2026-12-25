public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Qdrant_Types

extension QdrantContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Livez: Livez.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Qdrant.Failure) -> String
        }
    }
}

extension QdrantContracts.API.Livez: HTTP.Interface {}

extension QdrantContracts.API.Livez.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "livez"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Qdrant.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Qdrant.Failure.refusal)
    }
}
