import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalendarList: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var items: [Google.Calendar.CalendarListEntry]?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("nextSyncToken")
        public var nextSyncToken: String?

        public init(etag: String? = nil, items: [Google.Calendar.CalendarListEntry]? = nil, kind: String? = nil, nextPageToken: String? = nil, nextSyncToken: String? = nil) {
            self.etag = etag
            self.items = items
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.nextSyncToken = nextSyncToken
        }
    }
}
