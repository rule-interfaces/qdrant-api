public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Search {
    public struct Matrix: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Search {
    public var matrix: Qdrant.Path.Collection.Points.Search.Matrix { .init(contract: contract, collectionName: collectionName) }
}
