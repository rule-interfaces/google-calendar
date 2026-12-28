public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        @Named("accessRole")
        public var accessRole: String?
        @Named("defaultReminders")
        public var defaultReminders: [Google.Calendar.EventReminder]?
        public var description: String?
        public var etag: String?
        public var items: [Google.Calendar.Event]?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("nextSyncToken")
        public var nextSyncToken: String?
        public var summary: String?
        @Named("timeZone")
        public var timeZone: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accessRole: String? = nil,
            defaultReminders: [Google.Calendar.EventReminder]? = nil,
            description: String? = nil,
            etag: String? = nil,
            items: [Google.Calendar.Event]? = nil,
            kind: String? = nil,
            nextPageToken: String? = nil,
            nextSyncToken: String? = nil,
            summary: String? = nil,
            timeZone: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accessRole = accessRole
            self.defaultReminders = defaultReminders
            self.description = description
            self.etag = etag
            self.items = items
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.nextSyncToken = nextSyncToken
            self.summary = summary
            self.timeZone = timeZone
            self.updated = updated
        }
    }
}
