public import Coder
public import Google_Calendar_Types
public import IETF_RFC_3339

extension Google.Calendar.Path.Calendar.Events {
    public struct Watch: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
    }
}

extension Google.Calendar.Path.Calendar.Events {
    public var watch: Google.Calendar.Path.Calendar.Events.Watch { .init(contract: contract, calendarId: calendarId) }
}

extension Google.Calendar.Path.Calendar.Events.Watch {
    public func create(
        alwaysIncludeEmail: Bool? = nil,
        eventTypes: [GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery.EventTypes]? = nil,
        iCalUid: String? = nil,
        maxAttendees: Int32? = nil,
        maxResults: Int32? = nil,
        orderBy: GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery.OrderBy? = nil,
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
        updatedMin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        fields: String? = nil,
        address: String? = nil,
        expiration: Coder::Coder.Text<Int64>? = nil,
        id: String? = nil,
        kind: String? = nil,
        params: [String: String]? = nil,
        payload: Bool? = nil,
        resourceId: String? = nil,
        resourceUri: String? = nil,
        token: String? = nil,
        type: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Channel {
        try await self.contract.calendars.events.watch.create(
            calendarId: self.calendarId,
            GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery(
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
                updatedMin: updatedMin,
                fields: fields
            ),
            GoogleCalendarContracts.API.Calendars.Events.Watch.Request.Create(
                address: address,
                expiration: expiration,
                id: id,
                kind: kind,
                params: params,
                payload: payload,
                resourceId: resourceId,
                resourceUri: resourceUri,
                token: token,
                type: type
            )
        )
    }
}
