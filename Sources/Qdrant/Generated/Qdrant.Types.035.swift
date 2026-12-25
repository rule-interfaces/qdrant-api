public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionsResponse: Hashable, Sendable, JSON.Coded {
        public var collections: [Qdrant.CollectionDescription]

        public init(collections: [Qdrant.CollectionDescription]) {
            self.collections = collections
        }
    }
}
