import Byte
import JSON
import Qdrant
import Testing

@Suite struct `Qdrant.Description Tests` {}

extension `Qdrant.Description Tests` {
    @Test(arguments: [#"42"#, #""550e8400-e29b-41d4-a716-446655440000""#])
    func `a point id of the description reads and writes back`(text: Swift.String) throws {
        let input = text.utf8.map(Byte.init(bitPattern:))
        let id = try Qdrant.ExtendedPointId.coder.parse(input.span)

        var bytes: [UInt8] = []
        try Qdrant.ExtendedPointId.coder.serialize(id, into: &bytes)
        #expect(Swift.String(decoding: bytes, as: UTF8.self) == text)
    }

    @Test
    func `the largest unsigned 64-bit point id reads and writes back`() throws {
        let text = "18446744073709551615"
        let input = text.utf8.map(Byte.init(bitPattern:))
        let id = try Qdrant.ExtendedPointId.coder.parse(input.span)

        #expect(id == .integer(UInt64.max))
        var bytes: [UInt8] = []
        try Qdrant.ExtendedPointId.coder.serialize(id, into: &bytes)
        #expect(Swift.String(decoding: bytes, as: UTF8.self) == text)
    }

    @Test
    func `the collections example reads and writes back`() throws {
        let text = #"{"collections":[{"name":"arxiv-title"},{"name":"arxiv-abstract"}]}"#
        let input = text.utf8.map(Byte.init(bitPattern:))
        let response = try Qdrant.CollectionsResponse.coder.parse(input.span)

        #expect(response.collections.map(\.name) == ["arxiv-title", "arxiv-abstract"])
        var bytes: [UInt8] = []
        try Qdrant.CollectionsResponse.coder.serialize(response, into: &bytes)
        #expect(Swift.String(decoding: bytes, as: UTF8.self) == text)
    }

    @Test(arguments: [
        #"[0.875,0.140625,0.897599995136261]"#,
        #"[[0.875,0.140625],[0.758,0.28126]]"#,
        #"{"image-embeddings":[0.875,0.140625]}"#,
    ])
    func `each vector example reads and writes back`(text: Swift.String) throws {
        let input = text.utf8.map(Byte.init(bitPattern:))
        let vector = try Qdrant.VectorStruct.coder.parse(input.span)

        var bytes: [UInt8] = []
        try Qdrant.VectorStruct.coder.serialize(vector, into: &bytes)
        #expect(Swift.String(decoding: bytes, as: UTF8.self) == text)
    }

    @Test
    func `the snapshot example reads`() throws {
        let text = #"{"name":"my-collection-3766212330831337-2024-07-22-08-31-55.snapshot","creation_time":"2022-08-04T10:49:10","size":1000000,"checksum":"a1b2c3d4"}"#
        let input = text.utf8.map(Byte.init(bitPattern:))
        let snapshot = try Qdrant.SnapshotDescription.coder.parse(input.span)

        #expect(snapshot.name == "my-collection-3766212330831337-2024-07-22-08-31-55.snapshot")
        #expect(snapshot.size == 1_000_000)
        #expect(snapshot.creationTime == "2022-08-04T10:49:10")
        #expect(snapshot.checksum == "a1b2c3d4")
    }

    @Test
    func `the alias example reads and writes back`() throws {
        let text = #"{"alias_name":"blogs-title","collection_name":"arivx-title"}"#
        let input = text.utf8.map(Byte.init(bitPattern:))
        let alias = try Qdrant.AliasDescription.coder.parse(input.span)

        #expect(alias.aliasName == "blogs-title")
        var bytes: [UInt8] = []
        try Qdrant.AliasDescription.coder.serialize(alias, into: &bytes)
        #expect(Swift.String(decoding: bytes, as: UTF8.self) == text)
    }
}
