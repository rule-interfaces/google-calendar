public import Coder
public import Google_Calendar_Types
public import IETF_RFC_3339

extension Google.Calendar.Path.Calendar {
    public struct Events: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
    }
}

extension Google.Calendar.Path.Calendar {
    public var events: Google.Calendar.Path.Calendar.Events { .init(contract: contract, calendarId: calendarId) }
}

extension Google.Calendar.Path.Calendar.Events {
    public func list(
        alwaysIncludeEmail: Bool? = nil,
        eventTypes: [GoogleCalendarContracts.API.Calendars.Events.Request.ListQuery.EventTypes]? = nil,
        iCalUid: String? = nil,
        maxAttendees: Int32? = nil,
        maxResults: Int32? = nil,
        orderBy: GoogleCalendarContracts.API.Calendars.Events.Request.ListQuery.OrderBy? = nil,
        pageToken: String? = nil,
        privateExtendedProperty: [String]? = nil,
        q: String? = nil,
        sharedExtendedProperty: [String]? = nil,
        showDeleted: Bool? = nil,
        showHiddenInvitations: Bool? = nil,
        singleEvents: Bool? = nil,
        syncToken: String? = nil,
        timeMax: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeZone: String? = nil,
        updatedMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Events {
        try await self.contract.calendars.events.list(
            calendarId: self.calendarId,
            GoogleCalendarContracts.API.Calendars.Events.Request.ListQuery(
                alwaysIncludeEmail: alwaysIncludeEmail,
                eventTypes: eventTypes,
                iCalUid: iCalUid,
                maxAttendees: maxAttendees,
                maxResults: maxResults,
                orderBy: orderBy,
                pageToken: pageToken,
                privateExtendedProperty: privateExtendedProperty,
                q: q,
                sharedExtendedProperty: sharedExtendedProperty,
                showDeleted: showDeleted,
                showHiddenInvitations: showHiddenInvitations,
                singleEvents: singleEvents,
                syncToken: syncToken,
                timeMax: timeMax,
                timeMin: timeMin,
                timeZone: timeZone,
                updatedMin: updatedMin
            )
        )
    }

    public func create(
        _ query: GoogleCalendarContracts.API.Calendars.Events.Request.CreateQuery,
        _ request: GoogleCalendarContracts.API.Calendars.Events.Request.Create
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Event {
        try await self.contract.calendars.events.create(calendarId: self.calendarId, query, request)
    }
}
