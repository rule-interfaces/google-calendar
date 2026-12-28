public import Google_Calendar_Types

extension Google.Calendar.Path.Users.Me {
    public struct CalendarListEntry: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
    }
}

extension Google.Calendar.Path.Users.Me {
    public func calendarListEntry(_ calendarId: String) -> Google.Calendar.Path.Users.Me.CalendarListEntry { .init(contract: contract, calendarId: calendarId) }
}

extension Google.Calendar.Path.Users.Me.CalendarListEntry {
    public func get() async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarListEntry { try await self.contract.users.me.calendarList.get(calendarId: self.calendarId) }

    public func replace(
        _ query: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ReplaceQuery,
        _ request: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Replace
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarListEntry {
        try await self.contract.users.me.calendarList.replace(calendarId: self.calendarId, query, request)
    }

    public func update(
        _ query: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.UpdateQuery,
        _ request: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Update
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarListEntry {
        try await self.contract.users.me.calendarList.update(calendarId: self.calendarId, query, request)
    }

    public func delete() async throws(Google.Calendar.Failure) { try await self.contract.users.me.calendarList.delete(calendarId: self.calendarId) }
}
