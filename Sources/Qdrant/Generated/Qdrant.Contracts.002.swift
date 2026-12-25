public import Byte
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Qdrant_Types

extension QdrantContracts.API.Collections.Shards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshot: Snapshot.Interface, Sendable {
        public protocol Interface {
            func get(collectionName: String, shardId: Int64) async throws(Qdrant.Failure) -> [Byte]
        }
    }
}

extension QdrantContracts.API.Collections.Shards.Snapshot: HTTP.Interface {}

extension QdrantContracts.API.Collections.Shards.Snapshot.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "collections"
        \.collectionName
        "shards"
        \.shardId
        "snapshot"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Qdrant.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Qdrant.Failure.refusal)
    }
}
