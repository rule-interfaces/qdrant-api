public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Query: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points {
    public var query: Qdrant.Path.Collection.Points.Query { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Query {
    public func create(
        consistency: Qdrant.ReadConsistencyForm? = nil,
        timeout: Int64? = nil,
        shardKey: QdrantContracts.API.Collections.Points.Query.Request.Create.ShardKey? = nil,
        prefetch: QdrantContracts.API.Collections.Points.Query.Request.Create.Prefetch? = nil,
        query: QdrantContracts.API.Collections.Points.Query.Request.Create.Query? = nil,
        using: String? = nil,
        filter: QdrantContracts.API.Collections.Points.Query.Request.Create.Filter? = nil,
        params: QdrantContracts.API.Collections.Points.Query.Request.Create.Params? = nil,
        scoreThreshold: Double? = nil,
        limit: UInt? = nil,
        offset: UInt? = nil,
        withVector: QdrantContracts.API.Collections.Points.Query.Request.Create.WithVector? = nil,
        withPayload: QdrantContracts.API.Collections.Points.Query.Request.Create.WithPayload? = nil,
        lookupFrom: QdrantContracts.API.Collections.Points.Query.Request.Create.LookupFrom? = nil,
        withPrefetchScores: QdrantContracts.API.Collections.Points.Query.Request.Create.WithPrefetchScores? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Query.Reply.Create {
        try await self.contract.collections.points.query.create(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Points.Query.Request.CreateQuery(consistency: consistency, timeout: timeout),
            QdrantContracts.API.Collections.Points.Query.Request.Create(
                shardKey: shardKey,
                prefetch: prefetch,
                query: query,
                using: using,
                filter: filter,
                params: params,
                scoreThreshold: scoreThreshold,
                limit: limit,
                offset: offset,
                withVector: withVector,
                withPayload: withPayload,
                lookupFrom: lookupFrom,
                withPrefetchScores: withPrefetchScores
            )
        )
    }
}
