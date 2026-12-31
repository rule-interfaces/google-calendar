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
    public func get(fields: String? = nil) async throws(Google.Calendar.Failure) -> Google.Calendar.AclRule {
        try await self.contract.calendars.acl.get(calendarId: self.calendarId, ruleId: self.ruleId, GoogleCalendarContracts.API.Calendars.Acl.Request.GetQuery(fields: fields))
    }

    public func replace(
        sendNotifications: Bool? = nil,
        fields: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        role: String? = nil,
        scope: GoogleCalendarContracts.API.Calendars.Acl.Request.Replace.Scope? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.AclRule {
        try await self.contract.calendars.acl.replace(
            calendarId: self.calendarId,
            ruleId: self.ruleId,
            GoogleCalendarContracts.API.Calendars.Acl.Request.ReplaceQuery(sendNotifications: sendNotifications, fields: fields),
            GoogleCalendarContracts.API.Calendars.Acl.Request.Replace(etag: etag, id: id, kind: kind, role: role, scope: scope)
        )
    }

    public func update(
        sendNotifications: Bool? = nil,
        fields: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        role: String? = nil,
        scope: GoogleCalendarContracts.API.Calendars.Acl.Request.Update.Scope? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.AclRule {
        try await self.contract.calendars.acl.update(
            calendarId: self.calendarId,
            ruleId: self.ruleId,
            GoogleCalendarContracts.API.Calendars.Acl.Request.UpdateQuery(sendNotifications: sendNotifications, fields: fields),
            GoogleCalendarContracts.API.Calendars.Acl.Request.Update(etag: etag, id: id, kind: kind, role: role, scope: scope)
        )
    }

    public func delete() async throws(Google.Calendar.Failure) { try await self.contract.calendars.acl.delete(calendarId: self.calendarId, ruleId: self.ruleId) }
}
