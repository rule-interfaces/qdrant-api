public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Vectors: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection {
    public var vectors: Qdrant.Path.Collection.Vectors { .init(contract: contract, collectionName: collectionName) }
}
