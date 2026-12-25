#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Qdrant

    extension Qdrant {
        public static func client(origin: IETF.RFC.`3986`.URI, key: Qdrant.APIKey? = nil, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            var client = client.origin(origin)
            if let key {
                client = client.header(IETF.RFC.`9110`.Field(name: Qdrant.APIKey.field, value: try .init(key.description)))
            }
            return client
        }
    }
#endif
