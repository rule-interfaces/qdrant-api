public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Vectors: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}
