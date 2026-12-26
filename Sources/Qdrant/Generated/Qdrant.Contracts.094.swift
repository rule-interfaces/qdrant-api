public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Search: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points {
    public var search: Qdrant.Path.Collection.Points.Search { .init(contract: contract, collectionName: collectionName) }
}
