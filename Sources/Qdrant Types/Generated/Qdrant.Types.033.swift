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

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchMatrixOffsetsResponse: Hashable, Sendable, JSON.Coded {
        public var offsetsRow: [UInt64]
        public var offsetsCol: [UInt64]
        public var scores: [Double]
        public var ids: [Qdrant.ExtendedPointId]

        public init(offsetsRow: [UInt64], offsetsCol: [UInt64], scores: [Double], ids: [Qdrant.ExtendedPointId]) {
            self.offsetsRow = offsetsRow
            self.offsetsCol = offsetsCol
            self.scores = scores
            self.ids = ids
        }
    }
}
