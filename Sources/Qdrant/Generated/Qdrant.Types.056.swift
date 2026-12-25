public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceUsage: Hashable, Sendable, JSON.Coded {
        public var models: [String: Qdrant.ModelUsage]

        public init(models: [String: Qdrant.ModelUsage]) {
            self.models = models
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardKeyDescription: Hashable, Sendable, JSON.Coded {
        public var key: Qdrant.ShardKey

        public init(key: Qdrant.ShardKey) {
            self.key = key
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAliasOperation: Hashable, Sendable, JSON.Coded {
        public var createAlias: Qdrant.CreateAlias

        public init(createAlias: Qdrant.CreateAlias) {
            self.createAlias = createAlias
        }
    }
}
