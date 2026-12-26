public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayloadSelectorInclude: Hashable, Sendable, JSON.Coded {
        public var include: [String]

        public init(include: [String]) {
            self.include = include
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayloadSelectorExclude: Hashable, Sendable, JSON.Coded {
        public var exclude: [String]

        public init(exclude: [String]) {
            self.exclude = exclude
        }
    }
}
