import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventAttendee: Hashable, Sendable, JSON.Coded {
        @Named("additionalGuests")
        public var additionalGuests: Int32?
        @Named("asyncOperation")
        public var asyncOperation: String?
        public var comment: String?
        @Named("displayName")
        public var displayName: String?
        public var email: String?
        public var id: String?
        public var optional: Bool?
        public var organizer: Bool?
        public var resource: Bool?
        @Named("responseStatus")
        public var responseStatus: String?
        public var `self`: Bool?

        public init(
            additionalGuests: Int32? = nil,
            asyncOperation: String? = nil,
            comment: String? = nil,
            displayName: String? = nil,
            email: String? = nil,
            id: String? = nil,
            optional: Bool? = nil,
            organizer: Bool? = nil,
            resource: Bool? = nil,
            responseStatus: String? = nil,
            self _self: Bool? = nil
        ) {
            self.additionalGuests = additionalGuests
            self.asyncOperation = asyncOperation
            self.comment = comment
            self.displayName = displayName
            self.email = email
            self.id = id
            self.optional = optional
            self.organizer = organizer
            self.resource = resource
            self.responseStatus = responseStatus
            self.`self` = _self
        }
    }
}
