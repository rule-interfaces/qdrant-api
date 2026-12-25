public import JSON
public import JSON_Macros

extension Qdrant {
    public enum PayloadStorageType: Hashable, Sendable, JSON.Coded {
        indirect case object(Qdrant.PayloadStorageType.Object)
        indirect case objectValue(Qdrant.PayloadStorageType.ObjectValue)
        case other(JSON)
    }
}

extension Qdrant.PayloadStorageType.Object.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.PayloadStorageType.Object {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mmap
    }
}

extension Qdrant.PayloadStorageType.ObjectValue.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.PayloadStorageType.ObjectValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inRamMmap = "in_ram_mmap"
    }
}

extension Qdrant.PayloadStorageType {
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

extension Qdrant.PayloadStorageType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.PayloadStorageType.Object.TypeValue

        public init() {
            self.type = .mmap
        }

        private init(type: Qdrant.PayloadStorageType.Object.TypeValue) {
            self.type = type
        }
    }
}

extension Qdrant.PayloadStorageType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.PayloadStorageType.ObjectValue.TypeValue

        public init() {
            self.type = .inRamMmap
        }

        private init(type: Qdrant.PayloadStorageType.ObjectValue.TypeValue) {
            self.type = type
        }
    }
}
