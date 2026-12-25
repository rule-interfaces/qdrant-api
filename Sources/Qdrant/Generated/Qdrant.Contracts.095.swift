public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Search {
    public struct Matrix: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Search.Matrix {
    public var pairs: Qdrant.Path.Collection.Points.Search.Matrix.Pairs { .init(contract: contract, collectionName: collectionName) }

    public var offsets: Qdrant.Path.Collection.Points.Search.Matrix.Offsets { .init(contract: contract, collectionName: collectionName) }
}
