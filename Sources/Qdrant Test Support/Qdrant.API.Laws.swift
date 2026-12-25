public import Qdrant

extension Qdrant.API {
    @frozen
    public enum Laws {}
}

extension Qdrant.API.Laws {
    public static func reads(_ call: Qdrant.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Qdrant.API.router)
    }
}
