public import Google_Calendar_Types

extension Google.Calendar.Path.Calendar {
    public struct Rule: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
        package let ruleId: String
    }
}

extension Google.Calendar.Path.Calendar {
    public func rule(_ ruleId: String) -> Google.Calendar.Path.Calendar.Rule { .init(contract: contract, calendarId: calendarId, ruleId: ruleId) }
}

extension Google.Calendar.Path.Calendar.Rule {
    public func get() async throws(Google.Calendar.Failure) -> Google.Calendar.AclRule { try await self.contract.calendars.acl.get(calendarId: self.calendarId, ruleId: self.ruleId) }

    public func replace(
        _ query: GoogleCalendarContracts.API.Calendars.Acl.Request.ReplaceQuery,
        _ request: GoogleCalendarContracts.API.Calendars.Acl.Request.Replace
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.AclRule {
        try await self.contract.calendars.acl.replace(calendarId: self.calendarId, ruleId: self.ruleId, query, request)
    }

    public func update(
        _ query: GoogleCalendarContracts.API.Calendars.Acl.Request.UpdateQuery,
        _ request: GoogleCalendarContracts.API.Calendars.Acl.Request.Update
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.AclRule {
        try await self.contract.calendars.acl.update(calendarId: self.calendarId, ruleId: self.ruleId, query, request)
    }

    public func delete() async throws(Google.Calendar.Failure) { try await self.contract.calendars.acl.delete(calendarId: self.calendarId, ruleId: self.ruleId) }
}
