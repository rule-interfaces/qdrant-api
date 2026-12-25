public import JSON
public import JSON_Macros

extension Qdrant {
    public enum PayloadStorageType: Hashable, Sendable, JSON.Coded {
        indirect case object(Qdrant.PayloadStorageType.Object)
        indirect case objectValue(Qdrant.PayloadStorageType.ObjectValue)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("mmap") { return .object(try Qdrant.PayloadStorageType.Object.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("in_ram_mmap") { return .objectValue(try Qdrant.PayloadStorageType.ObjectValue.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try Qdrant.PayloadStorageType.Object.coder.json(value)
                    case .objectValue(let value): try Qdrant.PayloadStorageType.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.PayloadStorageType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension Qdrant.PayloadStorageType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
