public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchParams: Hashable, Sendable, JSON.Coded {
        public var hnswEf: UInt?
        public var exact: Bool?
        public var quantization: Qdrant.SearchParams.Quantization?
        public var indexedOnly: Bool?
        public var acorn: Qdrant.SearchParams.Acorn?
        public var idf: Qdrant.SearchParams.Idf?
        public var maxSparseDims: UInt?

        public init(
            hnswEf: UInt? = nil,
            exact: Bool? = nil,
            quantization: Qdrant.SearchParams.Quantization? = nil,
            indexedOnly: Bool? = nil,
            acorn: Qdrant.SearchParams.Acorn? = nil,
            idf: Qdrant.SearchParams.Idf? = nil,
            maxSparseDims: UInt? = nil
        ) {
            self.hnswEf = hnswEf
            self.exact = exact
            self.quantization = quantization
            self.indexedOnly = indexedOnly
            self.acorn = acorn
            self.idf = idf
            self.maxSparseDims = maxSparseDims
        }
    }
}

extension Qdrant.SearchParams.Quantization {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .quantizationSearchParams(try Qdrant.QuantizationSearchParams.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .quantizationSearchParams(let value): try Qdrant.QuantizationSearchParams.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.SearchParams.Acorn {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .acornSearchParams(try Qdrant.AcornSearchParams.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .acornSearchParams(let value): try Qdrant.AcornSearchParams.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.SearchParams.Idf {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .idfParams(try Qdrant.IdfParams.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .idfParams(let value): try Qdrant.IdfParams.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.SearchParams {
    public enum Quantization: Hashable, Sendable, JSON.Coded {
        indirect case quantizationSearchParams(Qdrant.QuantizationSearchParams)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.SearchParams {
    public enum Acorn: Hashable, Sendable, JSON.Coded {
        indirect case acornSearchParams(Qdrant.AcornSearchParams)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Qdrant.SearchParams {
    public enum Idf: Hashable, Sendable, JSON.Coded {
        indirect case idfParams(Qdrant.IdfParams)
        indirect case any(JSON)
        case other(JSON)
    }
}
