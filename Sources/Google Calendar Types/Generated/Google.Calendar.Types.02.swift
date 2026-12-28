public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AclRule: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var id: String?
        public var kind: String?
        public var role: String?
        public var scope: Google.Calendar.AclRule.Scope?

        public init(etag: String? = nil, id: String? = nil, kind: String? = nil, role: String? = nil, scope: Google.Calendar.AclRule.Scope? = nil) {
            self.etag = etag
            self.id = id
            self.kind = kind
            self.role = role
            self.scope = scope
        }
    }
}

extension Google.Calendar.AclRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var value: String?

        public init(type: String? = nil, value: String? = nil) {
            self.type = type
            self.value = value
        }
    }
}
