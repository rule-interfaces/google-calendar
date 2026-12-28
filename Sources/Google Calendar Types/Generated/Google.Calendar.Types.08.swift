public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventDateTime: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dateTime")
        public var dateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeZone")
        public var timeZone: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, dateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, timeZone: String? = nil) {
            self.date = date
            self.dateTime = dateTime
            self.timeZone = timeZone
        }
    }
}
