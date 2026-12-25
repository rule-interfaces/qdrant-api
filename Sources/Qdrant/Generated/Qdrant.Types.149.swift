public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldCondition: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var match: Qdrant.FieldCondition.Match?
        public var range: Qdrant.FieldCondition.Range?
        public var geoBoundingBox: Qdrant.FieldCondition.GeoBoundingBox?
        public var geoRadius: Qdrant.FieldCondition.GeoRadius?
        public var geoPolygon: Qdrant.FieldCondition.GeoPolygon?
        public var valuesCount: Qdrant.FieldCondition.ValuesCount?
        public var isEmpty: Bool?
        public var isNull: Bool?

        public init(
            key: String,
            match: Qdrant.FieldCondition.Match? = nil,
            range: Qdrant.FieldCondition.Range? = nil,
            geoBoundingBox: Qdrant.FieldCondition.GeoBoundingBox? = nil,
            geoRadius: Qdrant.FieldCondition.GeoRadius? = nil,
            geoPolygon: Qdrant.FieldCondition.GeoPolygon? = nil,
            valuesCount: Qdrant.FieldCondition.ValuesCount? = nil,
            isEmpty: Bool? = nil,
            isNull: Bool? = nil
        ) {
            self.key = key
            self.match = match
            self.range = range
            self.geoBoundingBox = geoBoundingBox
            self.geoRadius = geoRadius
            self.geoPolygon = geoPolygon
            self.valuesCount = valuesCount
            self.isEmpty = isEmpty
            self.isNull = isNull
        }
    }
}

extension Qdrant.FieldCondition {
    public enum Match: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.Match)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.Match.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.Match.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.FieldCondition {
    public enum Range: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.RangeInterface)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.RangeInterface.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.RangeInterface.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.FieldCondition {
    public enum GeoBoundingBox: Hashable, Sendable, JSON.Coded {
        indirect case geoBoundingBox(Qdrant.GeoBoundingBox)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["bottom_right", "top_left"]) { return .geoBoundingBox(try Qdrant.GeoBoundingBox.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .geoBoundingBox(let value): try Qdrant.GeoBoundingBox.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.FieldCondition {
    public enum GeoRadius: Hashable, Sendable, JSON.Coded {
        indirect case geoRadius(Qdrant.GeoRadius)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["center", "radius"]) { return .geoRadius(try Qdrant.GeoRadius.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .geoRadius(let value): try Qdrant.GeoRadius.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.FieldCondition {
    public enum GeoPolygon: Hashable, Sendable, JSON.Coded {
        indirect case geoPolygon(Qdrant.GeoPolygon)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["exterior"]) { return .geoPolygon(try Qdrant.GeoPolygon.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .geoPolygon(let value): try Qdrant.GeoPolygon.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.FieldCondition {
    public enum ValuesCount: Hashable, Sendable, JSON.Coded {
        indirect case valuesCount(Qdrant.ValuesCount)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .valuesCount(try Qdrant.ValuesCount.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .valuesCount(let value): try Qdrant.ValuesCount.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
