public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FusionQuery: Hashable, Sendable, JSON.Coded {
        public var fusion: Qdrant.FusionQuery.Fusion

        public init(fusion: Qdrant.FusionQuery.Fusion) {
            self.fusion = fusion
        }
    }
}

extension Qdrant.FusionQuery.Fusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rrf": .rrf
            case "dbsf": .dbsf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rrf: "rrf"
        case .dbsf: "dbsf"
        case .other(let value): value
        }
    }
}

extension Qdrant.FusionQuery {
    public enum Fusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rrf
        case dbsf
        case other(String)
    }
}
