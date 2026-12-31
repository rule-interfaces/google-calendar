public import Coder
public import Google_Calendar_Types
public import IETF_RFC_3339

extension Google.Calendar.Path.Calendar.Event {
    public struct Instances: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
        package let eventId: String
    }
}

extension Google.Calendar.Path.Calendar.Event {
    public var instances: Google.Calendar.Path.Calendar.Event.Instances { .init(contract: contract, calendarId: calendarId, eventId: eventId) }
}

extension Google.Calendar.Path.Calendar.Event.Instances {
    public func list(
        alwaysIncludeEmail: Bool? = nil,
        maxAttendees: Int32? = nil,
        maxResults: Int32? = nil,
        originalStart: String? = nil,
        pageToken: String? = nil,
        showDeleted: Bool? = nil,
        timeMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeZone: String? = nil,
        fields: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Events {
        try await self.contract.calendars.events.instances.list(
            calendarId: self.calendarId,
            eventId: self.eventId,
            GoogleCalendarContracts.API.Calendars.Events.Instances.Request.ListQuery(
                alwaysIncludeEmail: alwaysIncludeEmail,
                maxAttendees: maxAttendees,
                maxResults: maxResults,
                originalStart: originalStart,
                pageToken: pageToken,
                showDeleted: showDeleted,
                timeMax: timeMax,
                timeMin: timeMin,
                timeZone: timeZone,
                fields: fields
            )
        )
    }
}
