public import JSON
public import JSON_Macros

extension Qdrant {
    public enum PayloadStorageType: Hashable, Sendable, JSON.Coded {
        indirect case mmap(Qdrant.PayloadStorageType.Mmap)
        indirect case inRamMmap(Qdrant.PayloadStorageType.InRamMmap)
        case other(JSON)
    }
}

extension Qdrant.PayloadStorageType.Mmap.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.PayloadStorageType.Mmap {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mmap
    }
}

extension Qdrant.PayloadStorageType.InRamMmap.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.PayloadStorageType.InRamMmap {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inRamMmap = "in_ram_mmap"
    }
}

extension Qdrant.PayloadStorageType {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mmap") { return .mmap(try Qdrant.PayloadStorageType.Mmap.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("in_ram_mmap") { return .inRamMmap(try Qdrant.PayloadStorageType.InRamMmap.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mmap(let value): try Qdrant.PayloadStorageType.Mmap.coder.json(value)
                case .inRamMmap(let value): try Qdrant.PayloadStorageType.InRamMmap.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.PayloadStorageType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mmap: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.PayloadStorageType.Mmap.TypeValue

        public init() {
            self.type = .mmap
        }

        private init(type: Qdrant.PayloadStorageType.Mmap.TypeValue) {
            self.type = type
        }
    }
}

extension Qdrant.PayloadStorageType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InRamMmap: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.PayloadStorageType.InRamMmap.TypeValue

        public init() {
            self.type = .inRamMmap
        }

        private init(type: Qdrant.PayloadStorageType.InRamMmap.TypeValue) {
            self.type = type
        }
    }
}
