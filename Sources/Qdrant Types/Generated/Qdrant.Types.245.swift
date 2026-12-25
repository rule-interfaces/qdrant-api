public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchExcept: Hashable, Sendable, JSON.Coded {
        public var except: Qdrant.AnyVariants

        public init(except: Qdrant.AnyVariants) {
            self.except = except
        }
    }
}
