public import Coder
public import Google_Calendar_Types
public import IETF_RFC_3339

extension Google.Calendar.Path {
    public struct FreeBusy: Sendable {
        package let contract: GoogleCalendarContracts.API
    }
}

extension Google.Calendar.Path {
    public var freeBusy: Google.Calendar.Path.FreeBusy { .init(contract: contract) }
}

extension Google.Calendar.Path.FreeBusy {
    public func query(
        fields: String? = nil,
        calendarExpansionMax: Int32? = nil,
        groupExpansionMax: Int32? = nil,
        items: [Google.Calendar.FreeBusyRequestItem]? = nil,
        timeMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeZone: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.FreeBusyResponse {
        try await self.contract.freeBusy.query(
            GoogleCalendarContracts.API.FreeBusy.Request.Query2(fields: fields),
            GoogleCalendarContracts.API.FreeBusy.Request.Query(
                calendarExpansionMax: calendarExpansionMax,
                groupExpansionMax: groupExpansionMax,
                items: items,
                timeMax: timeMax,
                timeMin: timeMin,
                timeZone: timeZone
            )
        )
    }
}
