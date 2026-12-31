public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Query {
    public struct Groups: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Query {
    public var groups: Qdrant.Path.Collection.Points.Query.Groups { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Query.Groups {
    public func create(
        groupBy: String,
        consistency: Qdrant.ReadConsistencyForm? = nil,
        timeout: Int64? = nil,
        shardKey: QdrantContracts.API.Collections.Points.Query.Groups.Request.Create.ShardKey? = nil,
        prefetch: QdrantContracts.API.Collections.Points.Query.Groups.Request.Create.Prefetch? = nil,
        query: QdrantContracts.API.Collections.Points.Query.Groups.Request.Create.Query? = nil,
        using: String? = nil,
        filter: QdrantContracts.API.Collections.Points.Query.Groups.Request.Create.Filter? = nil,
        params: QdrantContracts.API.Collections.Points.Query.Groups.Request.Create.Params? = nil,
        scoreThreshold: Double? = nil,
        withVector: QdrantContracts.API.Collections.Points.Query.Groups.Request.Create.WithVector? = nil,
        withPayload: QdrantContracts.API.Collections.Points.Query.Groups.Request.Create.WithPayload? = nil,
        lookupFrom: QdrantContracts.API.Collections.Points.Query.Groups.Request.Create.LookupFrom? = nil,
        groupSize: UInt? = nil,
        limit: UInt? = nil,
        withLookup: QdrantContracts.API.Collections.Points.Query.Groups.Request.Create.WithLookup? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Query.Groups.Reply.Create {
        try await self.contract.collections.points.query.groups.create(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Points.Query.Groups.Request.CreateQuery(consistency: consistency, timeout: timeout),
            QdrantContracts.API.Collections.Points.Query.Groups.Request.Create(
                groupBy: groupBy,
                shardKey: shardKey,
                prefetch: prefetch,
                query: query,
                using: using,
                filter: filter,
                params: params,
                scoreThreshold: scoreThreshold,
                withVector: withVector,
                withPayload: withPayload,
                lookupFrom: lookupFrom,
                groupSize: groupSize,
                limit: limit,
                withLookup: withLookup
            )
        )
    }
}
