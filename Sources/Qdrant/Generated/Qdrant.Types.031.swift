public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupsResult: Hashable, Sendable, JSON.Coded {
        public var groups: [Qdrant.PointGroup]

        public init(groups: [Qdrant.PointGroup]) {
            self.groups = groups
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchMatrixPairsResponse: Hashable, Sendable, JSON.Coded {
        public var pairs: [Qdrant.SearchMatrixPair]

        public init(pairs: [Qdrant.SearchMatrixPair]) {
            self.pairs = pairs
        }
    }
}
