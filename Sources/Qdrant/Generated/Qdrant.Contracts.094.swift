public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Search: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Search {
    public var matrix: Qdrant.Path.Collection.Points.Search.Matrix { .init(contract: contract, collectionName: collectionName) }
}
