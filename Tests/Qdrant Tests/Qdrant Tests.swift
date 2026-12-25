#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Interface
    import Qdrant
    import Qdrant_HTTP_Client
    import Qdrant_Test_Support
    import Synchronization
    import Testing

    @Suite struct `Qdrant Tests` {}

    extension `Qdrant Tests` {
        @Test
        func `an upsert goes to the user's origin with the key and the points as JSON`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"time":0.002,"status":"ok","result":{"operation_id":0,"status":"completed"}}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://qdrant.example:6333")
            let qdrant = Qdrant.Path(Qdrant.API(over: try Qdrant.client(origin: origin, key: "secret", over: network)))

            _ = try await qdrant.collection("books").points.replace(
                .init(wait: true),
                .pointsList(.init(points: [.init(id: .integer(42), vector: .numberList([0.5, 0.25]))]))
            )

            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .put)
            #expect(request.target.reference == "https://qdrant.example:6333/collections/books/points?wait=true")
            #expect(request.headers[Qdrant.APIKey.field].first?.text == "secret")
            #expect(request.headers[.contentType].first?.text == "application/json")
            #expect(Swift.String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"points":[{"id":42,"vector":[0.5,0.25]}]}"#)
        }

        @Test
        func `a client without a key sends none`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: "healthz check passed".utf8.map(Byte.init(bitPattern:)))
            }
            let qdrant = Qdrant.API(over: try Qdrant.client(origin: IETF.RFC.`3986`.URI(unchecked: "http://localhost:6333"), over: network))

            #expect(try await qdrant.healthz.get() == "healthz check passed")

            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "http://localhost:6333/healthz")
            #expect(request.headers[Qdrant.APIKey.field].isEmpty)
        }
    }
#endif
