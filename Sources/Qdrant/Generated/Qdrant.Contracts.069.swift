public import Qdrant_Types

extension Qdrant.Path {
    public struct Collection: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path {
    public func collection(_ collectionName: String) -> Qdrant.Path.Collection { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.GetCollectionName { try await self.contract.collections.get(collectionName: self.collectionName) }

    public func replace(
        timeout: Int64? = nil,
        vectors: Qdrant.VectorsConfig? = nil,
        shardNumber: UInt32? = nil,
        shardingMethod: QdrantContracts.API.Collections.Request.Replace.ShardingMethod? = nil,
        replicationFactor: UInt32? = nil,
        writeConsistencyFactor: UInt32? = nil,
        onDiskPayload: Bool? = nil,
        payload: QdrantContracts.API.Collections.Request.Replace.Payload? = nil,
        idTracker: QdrantContracts.API.Collections.Request.Replace.IdTracker? = nil,
        rescoringStrategy: QdrantContracts.API.Collections.Request.Replace.RescoringStrategy? = nil,
        hnswConfig: QdrantContracts.API.Collections.Request.Replace.HnswConfig? = nil,
        walConfig: QdrantContracts.API.Collections.Request.Replace.WalConfig? = nil,
        optimizersConfig: QdrantContracts.API.Collections.Request.Replace.OptimizersConfig? = nil,
        quantizationConfig: QdrantContracts.API.Collections.Request.Replace.QuantizationConfig? = nil,
        sparseVectors: [String: Qdrant.SparseVectorParams]? = nil,
        strictModeConfig: QdrantContracts.API.Collections.Request.Replace.StrictModeConfig? = nil,
        metadata: QdrantContracts.API.Collections.Request.Replace.Metadata? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Replace {
        try await self.contract.collections.replace(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Request.ReplaceQuery(timeout: timeout),
            QdrantContracts.API.Collections.Request.Replace(
                vectors: vectors,
                shardNumber: shardNumber,
                shardingMethod: shardingMethod,
                replicationFactor: replicationFactor,
                writeConsistencyFactor: writeConsistencyFactor,
                onDiskPayload: onDiskPayload,
                payload: payload,
                idTracker: idTracker,
                rescoringStrategy: rescoringStrategy,
                hnswConfig: hnswConfig,
                walConfig: walConfig,
                optimizersConfig: optimizersConfig,
                quantizationConfig: quantizationConfig,
                sparseVectors: sparseVectors,
                strictModeConfig: strictModeConfig,
                metadata: metadata
            )
        )
    }

    public func update(
        timeout: Int64? = nil,
        vectors: QdrantContracts.API.Collections.Request.Update.Vectors? = nil,
        optimizersConfig: QdrantContracts.API.Collections.Request.Update.OptimizersConfig? = nil,
        params: QdrantContracts.API.Collections.Request.Update.Params? = nil,
        hnswConfig: QdrantContracts.API.Collections.Request.Update.HnswConfig? = nil,
        quantizationConfig: QdrantContracts.API.Collections.Request.Update.QuantizationConfig? = nil,
        sparseVectors: QdrantContracts.API.Collections.Request.Update.SparseVectors? = nil,
        strictModeConfig: QdrantContracts.API.Collections.Request.Update.StrictModeConfig? = nil,
        metadata: QdrantContracts.API.Collections.Request.Update.Metadata? = nil,
        rescoringStrategy: QdrantContracts.API.Collections.Request.Update.RescoringStrategy? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Update {
        try await self.contract.collections.update(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Request.UpdateQuery(timeout: timeout),
            QdrantContracts.API.Collections.Request.Update(
                vectors: vectors,
                optimizersConfig: optimizersConfig,
                params: params,
                hnswConfig: hnswConfig,
                quantizationConfig: quantizationConfig,
                sparseVectors: sparseVectors,
                strictModeConfig: strictModeConfig,
                metadata: metadata,
                rescoringStrategy: rescoringStrategy
            )
        )
    }

    public func delete(timeout: Int64? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Delete {
        try await self.contract.collections.delete(collectionName: self.collectionName, QdrantContracts.API.Collections.Request.DeleteQuery(timeout: timeout))
    }

    public func facet(
        key: String,
        consistency: Qdrant.ReadConsistencyForm? = nil,
        timeout: Int64? = nil,
        shardKey: QdrantContracts.API.Collections.Request.Facet.ShardKey? = nil,
        limit: UInt? = nil,
        filter: QdrantContracts.API.Collections.Request.Facet.Filter? = nil,
        exact: Bool? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Reply.Facet {
        try await self.contract.collections.facet(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Request.FacetQuery(consistency: consistency, timeout: timeout),
            QdrantContracts.API.Collections.Request.Facet(key: key, shardKey: shardKey, limit: limit, filter: filter, exact: exact)
        )
    }
}
