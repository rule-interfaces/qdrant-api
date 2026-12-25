public import Qdrant

extension Qdrant.API {
    public static func served(_ api: Qdrant.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
