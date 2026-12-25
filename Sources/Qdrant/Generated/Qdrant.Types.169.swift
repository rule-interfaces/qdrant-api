public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RrfQuery: Hashable, Sendable, JSON.Coded {
        public var rrf: Qdrant.Rrf

        public init(rrf: Qdrant.Rrf) {
            self.rrf = rrf
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DbsfQuery: Hashable, Sendable, JSON.Coded {
        public var dbsf: Qdrant.Dbsf

        public init(dbsf: Qdrant.Dbsf) {
            self.dbsf = dbsf
        }
    }
}
