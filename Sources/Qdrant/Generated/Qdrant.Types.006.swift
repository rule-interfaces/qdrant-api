public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionsAliasesResponse: Hashable, Sendable, JSON.Coded {
        public var aliases: [Qdrant.AliasDescription]

        public init(aliases: [Qdrant.AliasDescription]) {
            self.aliases = aliases
        }
    }
}
