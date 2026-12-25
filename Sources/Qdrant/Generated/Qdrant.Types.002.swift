public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var hardware: Qdrant.Usage.Hardware?
        public var inference: Qdrant.Usage.Inference?

        public init(hardware: Qdrant.Usage.Hardware? = nil, inference: Qdrant.Usage.Inference? = nil) {
            self.hardware = hardware
            self.inference = inference
        }
    }
}

extension Qdrant.Usage {
    public enum Hardware: Hashable, Sendable, JSON.Coded {
        indirect case hardwareUsage(Qdrant.HardwareUsage)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .hardwareUsage(try Qdrant.HardwareUsage.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .hardwareUsage(let value): try Qdrant.HardwareUsage.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.Usage {
    public enum Inference: Hashable, Sendable, JSON.Coded {
        indirect case inferenceUsage(Qdrant.InferenceUsage)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["models"]) { return .inferenceUsage(try Qdrant.InferenceUsage.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .inferenceUsage(let value): try Qdrant.InferenceUsage.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
