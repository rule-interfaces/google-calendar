public import Google_Calendar_Types

extension Google.Calendar.Path.Calendar {
    public struct Event: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
        package let eventId: String
    }
}

extension Google.Calendar.Path.Calendar {
    public func event(_ eventId: String) -> Google.Calendar.Path.Calendar.Event { .init(contract: contract, calendarId: calendarId, eventId: eventId) }
}

extension Google.Calendar.Path.Calendar.Event {
    public func get(alwaysIncludeEmail: Bool? = nil, maxAttendees: Int32? = nil, timeZone: String? = nil) async throws(Google.Calendar.Failure) -> Google.Calendar.Event {
        try await self.contract.calendars.events.get(
            calendarId: self.calendarId,
            eventId: self.eventId,
            GoogleCalendarContracts.API.Calendars.Events.Request.GetQuery(alwaysIncludeEmail: alwaysIncludeEmail, maxAttendees: maxAttendees, timeZone: timeZone)
        )
    }

    public func replace(
        _ query: GoogleCalendarContracts.API.Calendars.Events.Request.ReplaceQuery,
        _ request: GoogleCalendarContracts.API.Calendars.Events.Request.Replace
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Event {
        try await self.contract.calendars.events.replace(calendarId: self.calendarId, eventId: self.eventId, query, request)
    }

    public func update(
        _ query: GoogleCalendarContracts.API.Calendars.Events.Request.UpdateQuery,
        _ request: GoogleCalendarContracts.API.Calendars.Events.Request.Update
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Event {
        try await self.contract.calendars.events.update(calendarId: self.calendarId, eventId: self.eventId, query, request)
    }

    public func delete(sendNotifications: Bool? = nil, sendUpdates: GoogleCalendarContracts.API.Calendars.Events.Request.DeleteQuery.SendUpdates? = nil) async throws(Google.Calendar.Failure) {
        try await self.contract.calendars.events.delete(
            calendarId: self.calendarId,
            eventId: self.eventId,
            GoogleCalendarContracts.API.Calendars.Events.Request.DeleteQuery(sendNotifications: sendNotifications, sendUpdates: sendUpdates)
        )
    }

    public func move(
        destination: String,
        sendNotifications: Bool? = nil,
        sendUpdates: GoogleCalendarContracts.API.Calendars.Events.Request.MoveQuery.SendUpdates? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Event {
        try await self.contract.calendars.events.move(
            calendarId: self.calendarId,
            eventId: self.eventId,
            GoogleCalendarContracts.API.Calendars.Events.Request.MoveQuery(destination: destination, sendNotifications: sendNotifications, sendUpdates: sendUpdates)
        )
    }
}
