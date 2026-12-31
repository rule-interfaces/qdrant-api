public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import Qdrant_Types

extension Qdrant.Path.Collection.Snapshots {
    public struct Recover: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Snapshots {
    public var recover: Qdrant.Path.Collection.Snapshots.Recover { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Snapshots.Recover {
    public func replace(
        location: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        wait: Bool? = nil,
        priority: QdrantContracts.API.Collections.Snapshots.Recover.Request.Replace.Priority? = nil,
        checksum: String? = nil,
        apiKey: String? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Snapshots.Recover.Reply.ReplaceReply {
        try await self.contract.collections.snapshots.recover.replace(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Snapshots.Recover.Request.ReplaceQuery(wait: wait),
            QdrantContracts.API.Collections.Snapshots.Recover.Request.Replace(location: location, priority: priority, checksum: checksum, apiKey: apiKey)
        ).body
    }

    public func replaceReply(
        location: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        wait: Bool? = nil,
        priority: QdrantContracts.API.Collections.Snapshots.Recover.Request.Replace.Priority? = nil,
        checksum: String? = nil,
        apiKey: String? = nil
    ) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Snapshots.Recover.Reply.ReplaceReply> {
        try await self.contract.collections.snapshots.recover.replace(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Snapshots.Recover.Request.ReplaceQuery(wait: wait),
            QdrantContracts.API.Collections.Snapshots.Recover.Request.Replace(location: location, priority: priority, checksum: checksum, apiKey: apiKey)
        )
    }
}
