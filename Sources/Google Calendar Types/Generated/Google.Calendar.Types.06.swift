import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventBirthdayProperties: Hashable, Sendable, JSON.Coded {
        public var contact: String?
        @Named("customTypeName")
        public var customTypeName: String?
        public var type: String?

        public init(contact: String? = nil, customTypeName: String? = nil, type: String? = nil) {
            self.contact = contact
            self.customTypeName = customTypeName
            self.type = type
        }
    }
}
