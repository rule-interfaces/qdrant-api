public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SliceCondition: Hashable, Sendable, JSON.Coded {
        public var slice: Qdrant.Slice

        public init(slice: Qdrant.Slice) {
            self.slice = slice
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NestedCondition: Hashable, Sendable, JSON.Coded {
        public var nested: Qdrant.NestedValue

        public init(nested: Qdrant.NestedValue) {
            self.nested = nested
        }
    }
}
