public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Setting: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var value: String?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, value: String? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.value = value
        }
    }
}
