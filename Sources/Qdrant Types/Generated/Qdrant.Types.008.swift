public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateResult: Hashable, Sendable, JSON.Coded {
        public var status: Qdrant.UpdateResult.Status
        public var operationId: UInt64?

        public init(status: Qdrant.UpdateResult.Status, operationId: UInt64? = nil) {
            self.status = status
            self.operationId = operationId
        }
    }
}

extension Qdrant.UpdateResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "acknowledged": .acknowledged
            case "completed": .completed
            case "wait_timeout": .waitTimeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acknowledged: "acknowledged"
        case .completed: "completed"
        case .waitTimeout: "wait_timeout"
        case .other(let value): value
        }
    }
}

extension Qdrant.UpdateResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acknowledged
        case completed
        case waitTimeout
        case other(String)
    }
}
