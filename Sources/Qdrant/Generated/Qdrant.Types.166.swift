public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendQuery: Hashable, Sendable, JSON.Coded {
        public var recommend: Qdrant.RecommendInput

        public init(recommend: Qdrant.RecommendInput) {
            self.recommend = recommend
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoverQuery: Hashable, Sendable, JSON.Coded {
        public var discover: Qdrant.DiscoverInput

        public init(discover: Qdrant.DiscoverInput) {
            self.discover = discover
        }
    }
}
