# google-calendar

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

The Google Calendar API in Swift, generated from Google's discovery document.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-calendar", branch: "main")`
- `.product(name: "Google Calendar", package: "google-calendar")`
- `.product(name: "Google Calendar HTTP Client", package: "google-calendar")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Calendar Test Support", package: "google-calendar")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "Google Calendar Generator" generate` writes the files again, and `coverage` in its place lists what is missing.

## Products

- `Google Calendar` (library)
- `Google Calendar HTTP Client` (library)
- `Google Calendar Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Google_Calendar

- `Google.Calendar.API` (typealias)
- `Google.Calendar.Path` (struct)
- `Google.Calendar.Path.Calendar` (struct)
- `Google.Calendar.Path.Calendar.Acl` (struct)
- `Google.Calendar.Path.Calendar.Acl.Watch` (struct)
- `Google.Calendar.Path.Calendar.Event` (struct)
- `Google.Calendar.Path.Calendar.Event.Instances` (struct)
- `Google.Calendar.Path.Calendar.Events` (struct)
- `Google.Calendar.Path.Calendar.Events.Import` (struct)
- `Google.Calendar.Path.Calendar.Events.QuickAdd` (struct)
- `Google.Calendar.Path.Calendar.Events.Watch` (struct)
- `Google.Calendar.Path.Calendar.Rule` (struct)
- `Google.Calendar.Path.Calendars` (struct)
- `Google.Calendar.Path.Channels` (struct)
- `Google.Calendar.Path.Channels.Stop` (struct)
- `Google.Calendar.Path.Colors` (struct)
- `Google.Calendar.Path.FreeBusy` (struct)
- `Google.Calendar.Path.Users` (struct)
- `Google.Calendar.Path.Users.Me` (struct)
- `Google.Calendar.Path.Users.Me.CalendarList` (struct)
- `Google.Calendar.Path.Users.Me.CalendarList.Watch` (struct)
- `Google.Calendar.Path.Users.Me.CalendarListEntry` (struct)
- `Google.Calendar.Path.Users.Me.Setting` (struct)
- `Google.Calendar.Path.Users.Me.Settings` (struct)
- `Google.Calendar.Path.Users.Me.Settings.Watch` (struct)
- `GoogleCalendarContracts` (enum)
- `GoogleCalendarContracts.API` (struct)
- `GoogleCalendarContracts.API.Calendars` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl.Interface` (protocol)
- `GoogleCalendarContracts.API.Calendars.Acl.Request` (enum)
- `GoogleCalendarContracts.API.Calendars.Acl.Request.Create` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl.Request.Create.Scope` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl.Request.CreateQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl.Request.ListQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl.Request.Replace` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl.Request.Replace.Scope` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl.Request.ReplaceQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl.Request.Update` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl.Request.Update.Scope` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl.Request.UpdateQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl.Watch` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl.Watch.Interface` (protocol)
- `GoogleCalendarContracts.API.Calendars.Acl.Watch.Request` (enum)
- `GoogleCalendarContracts.API.Calendars.Acl.Watch.Request.Create` (struct)
- `GoogleCalendarContracts.API.Calendars.Acl.Watch.Request.CreateQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Events` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Import` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Import.Interface` (protocol)
- `GoogleCalendarContracts.API.Calendars.Events.Import.Request` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Creator` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.ExtendedProperties` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Gadget` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Organizer` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Reminders` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Import.Request.Create.Source` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Import.Request.CreateQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Instances` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Instances.Interface` (protocol)
- `GoogleCalendarContracts.API.Calendars.Events.Instances.Request` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.Instances.Request.ListQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Interface` (protocol)
- `GoogleCalendarContracts.API.Calendars.Events.QuickAdd` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Interface` (protocol)
- `GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Request` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Request.CreateQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.QuickAdd.Request.CreateQuery.SendUpdates` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.Request` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Create` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Create.Creator` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Create.ExtendedProperties` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Create.Gadget` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Create.Organizer` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Create.Reminders` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Create.Source` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.CreateQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.CreateQuery.SendUpdates` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.Request.DeleteQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.DeleteQuery.SendUpdates` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.Request.GetQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.ListQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.ListQuery.EventTypes` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.Request.ListQuery.OrderBy` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.Request.MoveQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.MoveQuery.SendUpdates` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Replace` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Replace.Creator` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Replace.ExtendedProperties` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Replace.Gadget` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Replace.Organizer` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Replace.Reminders` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Replace.Source` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.ReplaceQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.ReplaceQuery.SendUpdates` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Update` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Update.Creator` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Update.ExtendedProperties` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Update.Gadget` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Update.Organizer` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Update.Reminders` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.Update.Source` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.UpdateQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Request.UpdateQuery.SendUpdates` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.Watch` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Watch.Interface` (protocol)
- `GoogleCalendarContracts.API.Calendars.Events.Watch.Request` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.Watch.Request.Create` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery.EventTypes` (enum)
- `GoogleCalendarContracts.API.Calendars.Events.Watch.Request.CreateQuery.OrderBy` (enum)
- `GoogleCalendarContracts.API.Calendars.Interface` (protocol)
- `GoogleCalendarContracts.API.Calendars.Request` (enum)
- `GoogleCalendarContracts.API.Calendars.Request.Create` (struct)
- `GoogleCalendarContracts.API.Calendars.Request.Create.WorkingHours` (struct)
- `GoogleCalendarContracts.API.Calendars.Request.Create.WorkingHours.AvailableTimes` (struct)
- `GoogleCalendarContracts.API.Calendars.Request.Replace` (struct)
- `GoogleCalendarContracts.API.Calendars.Request.Replace.WorkingHours` (struct)
- `GoogleCalendarContracts.API.Calendars.Request.Replace.WorkingHours.AvailableTimes` (struct)
- `GoogleCalendarContracts.API.Calendars.Request.TransferOwnershipQuery` (struct)
- `GoogleCalendarContracts.API.Calendars.Request.Update` (struct)
- `GoogleCalendarContracts.API.Calendars.Request.Update.WorkingHours` (struct)
- `GoogleCalendarContracts.API.Calendars.Request.Update.WorkingHours.AvailableTimes` (struct)
- `GoogleCalendarContracts.API.Channels` (struct)
- `GoogleCalendarContracts.API.Channels.Interface` (protocol)
- `GoogleCalendarContracts.API.Channels.Stop` (struct)
- `GoogleCalendarContracts.API.Channels.Stop.Interface` (protocol)
- `GoogleCalendarContracts.API.Channels.Stop.Request` (enum)
- `GoogleCalendarContracts.API.Channels.Stop.Request.Create` (struct)
- `GoogleCalendarContracts.API.Colors` (struct)
- `GoogleCalendarContracts.API.Colors.Interface` (protocol)
- `GoogleCalendarContracts.API.FreeBusy` (struct)
- `GoogleCalendarContracts.API.FreeBusy.Interface` (protocol)
- `GoogleCalendarContracts.API.FreeBusy.Request` (enum)
- `GoogleCalendarContracts.API.FreeBusy.Request.Query` (struct)
- `GoogleCalendarContracts.API.Interface` (protocol)
- `GoogleCalendarContracts.API.Users` (struct)
- `GoogleCalendarContracts.API.Users.Interface` (protocol)
- `GoogleCalendarContracts.API.Users.Me` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Interface` (protocol)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Request` (enum)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Create` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Create.NotificationSettings` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Request.CreateQuery` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ListQuery` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ListQuery.MinAccessRole` (enum)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Replace` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Replace.NotificationSettings` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ReplaceQuery` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Update` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Update.NotificationSettings` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Request.UpdateQuery` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Watch` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Interface` (protocol)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request` (enum)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.Create` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.CreateQuery` (struct)
- `GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.CreateQuery.MinAccessRole` (enum)
- `GoogleCalendarContracts.API.Users.Me.Interface` (protocol)
- `GoogleCalendarContracts.API.Users.Me.Settings` (struct)
- `GoogleCalendarContracts.API.Users.Me.Settings.Interface` (protocol)
- `GoogleCalendarContracts.API.Users.Me.Settings.Request` (enum)
- `GoogleCalendarContracts.API.Users.Me.Settings.Request.ListQuery` (struct)
- `GoogleCalendarContracts.API.Users.Me.Settings.Watch` (struct)
- `GoogleCalendarContracts.API.Users.Me.Settings.Watch.Interface` (protocol)
- `GoogleCalendarContracts.API.Users.Me.Settings.Watch.Request` (enum)
- `GoogleCalendarContracts.API.Users.Me.Settings.Watch.Request.Create` (struct)
- `GoogleCalendarContracts.API.Users.Me.Settings.Watch.Request.CreateQuery` (struct)

### Google_Calendar_Test_Support

- `GoogleCalendarContracts.API.Laws` (enum)

### Google_Calendar_Types

- `Google.Calendar` (enum)
- `Google.Calendar.Acl` (struct)
- `Google.Calendar.AclRule` (struct)
- `Google.Calendar.AclRule.Scope` (struct)
- `Google.Calendar.Calendar` (struct)
- `Google.Calendar.Calendar.WorkingHours` (struct)
- `Google.Calendar.Calendar.WorkingHours.AvailableTimes` (struct)
- `Google.Calendar.CalendarList` (struct)
- `Google.Calendar.CalendarListEntry` (struct)
- `Google.Calendar.CalendarListEntry.NotificationSettings` (struct)
- `Google.Calendar.CalendarNotification` (struct)
- `Google.Calendar.Channel` (struct)
- `Google.Calendar.ColorDefinition` (struct)
- `Google.Calendar.Colors` (struct)
- `Google.Calendar.ConferenceData` (struct)
- `Google.Calendar.ConferenceParameters` (struct)
- `Google.Calendar.ConferenceParametersAddOnParameters` (struct)
- `Google.Calendar.ConferenceProperties` (struct)
- `Google.Calendar.ConferenceRequestStatus` (struct)
- `Google.Calendar.ConferenceSolution` (struct)
- `Google.Calendar.ConferenceSolutionKey` (struct)
- `Google.Calendar.CreateConferenceRequest` (struct)
- `Google.Calendar.EntryPoint` (struct)
- `Google.Calendar.Error` (struct)
- `Google.Calendar.Event` (struct)
- `Google.Calendar.Event.Creator` (struct)
- `Google.Calendar.Event.ExtendedProperties` (struct)
- `Google.Calendar.Event.Gadget` (struct)
- `Google.Calendar.Event.Organizer` (struct)
- `Google.Calendar.Event.Reminders` (struct)
- `Google.Calendar.Event.Source` (struct)
- `Google.Calendar.EventAttachment` (struct)
- `Google.Calendar.EventAttendee` (struct)
- `Google.Calendar.EventBirthdayProperties` (struct)
- `Google.Calendar.EventDateTime` (struct)
- `Google.Calendar.EventFocusTimeProperties` (struct)
- `Google.Calendar.EventLabel` (struct)
- `Google.Calendar.EventOutOfOfficeProperties` (struct)
- `Google.Calendar.EventReminder` (struct)
- `Google.Calendar.EventWorkingLocationProperties` (struct)
- `Google.Calendar.EventWorkingLocationProperties.CustomLocation` (struct)
- `Google.Calendar.EventWorkingLocationProperties.OfficeLocation` (struct)
- `Google.Calendar.Events` (struct)
- `Google.Calendar.Failure` (enum)
- `Google.Calendar.Failure.Explanation` (struct)
- `Google.Calendar.Failure.Refusal` (struct)
- `Google.Calendar.Failure.Refusal.Body` (typealias)
- `Google.Calendar.Failure.Refusal.Buffer` (typealias)
- `Google.Calendar.Failure.Refusal.Failure` (typealias)
- `Google.Calendar.Failure.Refusal.Input` (typealias)
- `Google.Calendar.Failure.Refusal.Output` (typealias)
- `Google.Calendar.FreeBusyCalendar` (struct)
- `Google.Calendar.FreeBusyGroup` (struct)
- `Google.Calendar.FreeBusyRequestItem` (struct)
- `Google.Calendar.FreeBusyResponse` (struct)
- `Google.Calendar.LabelProperties` (struct)
- `Google.Calendar.Setting` (struct)
- `Google.Calendar.Settings` (struct)
- `Google.Calendar.TimePeriod` (struct)

## Operations

### `GoogleCalendarContracts.API.Calendars`

- `clear(calendarId:)`: `POST /calendar/v3/calendars/{calendarId}/clear`
- `get(calendarId:)`: `GET /calendar/v3/calendars/{calendarId}`
- `replace(calendarId:_:)`: `PUT /calendar/v3/calendars/{calendarId}`
- `update(calendarId:_:)`: `PATCH /calendar/v3/calendars/{calendarId}`
- `delete(calendarId:)`: `DELETE /calendar/v3/calendars/{calendarId}`
- `create(_:)`: `POST /calendar/v3/calendars`
- `transferOwnership(calendarId:_:)`: `POST /calendar/v3/calendars/{calendarId}/transferOwnership`

### `GoogleCalendarContracts.API.Calendars.Acl`

- `get(calendarId:ruleId:)`: `GET /calendar/v3/calendars/{calendarId}/acl/{ruleId}`
- `replace(calendarId:ruleId:_:_:)`: `PUT /calendar/v3/calendars/{calendarId}/acl/{ruleId}`
- `update(calendarId:ruleId:_:_:)`: `PATCH /calendar/v3/calendars/{calendarId}/acl/{ruleId}`
- `delete(calendarId:ruleId:)`: `DELETE /calendar/v3/calendars/{calendarId}/acl/{ruleId}`
- `list(calendarId:_:)`: `GET /calendar/v3/calendars/{calendarId}/acl`
- `create(calendarId:_:_:)`: `POST /calendar/v3/calendars/{calendarId}/acl`

### `GoogleCalendarContracts.API.Calendars.Acl.Watch`

- `create(calendarId:_:_:)`: `POST /calendar/v3/calendars/{calendarId}/acl/watch`

### `GoogleCalendarContracts.API.Calendars.Events`

- `get(calendarId:eventId:_:)`: `GET /calendar/v3/calendars/{calendarId}/events/{eventId}`
- `replace(calendarId:eventId:_:_:)`: `PUT /calendar/v3/calendars/{calendarId}/events/{eventId}`
- `update(calendarId:eventId:_:_:)`: `PATCH /calendar/v3/calendars/{calendarId}/events/{eventId}`
- `delete(calendarId:eventId:_:)`: `DELETE /calendar/v3/calendars/{calendarId}/events/{eventId}`
- `list(calendarId:_:)`: `GET /calendar/v3/calendars/{calendarId}/events`
- `create(calendarId:_:_:)`: `POST /calendar/v3/calendars/{calendarId}/events`
- `move(calendarId:eventId:_:)`: `POST /calendar/v3/calendars/{calendarId}/events/{eventId}/move`

### `GoogleCalendarContracts.API.Calendars.Events.Import`

- `create(calendarId:_:_:)`: `POST /calendar/v3/calendars/{calendarId}/events/import`

### `GoogleCalendarContracts.API.Calendars.Events.Instances`

- `list(calendarId:eventId:_:)`: `GET /calendar/v3/calendars/{calendarId}/events/{eventId}/instances`

### `GoogleCalendarContracts.API.Calendars.Events.QuickAdd`

- `create(calendarId:_:)`: `POST /calendar/v3/calendars/{calendarId}/events/quickAdd`

### `GoogleCalendarContracts.API.Calendars.Events.Watch`

- `create(calendarId:_:_:)`: `POST /calendar/v3/calendars/{calendarId}/events/watch`

### `GoogleCalendarContracts.API.Channels.Stop`

- `create(_:)`: `POST /calendar/v3/channels/stop`

### `GoogleCalendarContracts.API.Colors`

- `get()`: `GET /calendar/v3/colors`

### `GoogleCalendarContracts.API.FreeBusy`

- `query(_:)`: `POST /calendar/v3/freeBusy`

### `GoogleCalendarContracts.API.Users.Me.CalendarList`

- `get(calendarId:)`: `GET /calendar/v3/users/me/calendarList/{calendarId}`
- `replace(calendarId:_:_:)`: `PUT /calendar/v3/users/me/calendarList/{calendarId}`
- `update(calendarId:_:_:)`: `PATCH /calendar/v3/users/me/calendarList/{calendarId}`
- `delete(calendarId:)`: `DELETE /calendar/v3/users/me/calendarList/{calendarId}`
- `list(_:)`: `GET /calendar/v3/users/me/calendarList`
- `create(_:_:)`: `POST /calendar/v3/users/me/calendarList`

### `GoogleCalendarContracts.API.Users.Me.CalendarList.Watch`

- `create(_:_:)`: `POST /calendar/v3/users/me/calendarList/watch`

### `GoogleCalendarContracts.API.Users.Me.Settings`

- `get(setting:)`: `GET /calendar/v3/users/me/settings/{setting}`
- `list(_:)`: `GET /calendar/v3/users/me/settings`

### `GoogleCalendarContracts.API.Users.Me.Settings.Watch`

- `create(_:_:)`: `POST /calendar/v3/users/me/settings/watch`

## Laws

- `Google.Calendar.API.Laws.reads(_:)`

## Left out

- Push notifications: `watch` registers a channel and `channels.stop` ends it; the messages Google then posts to the channel's address carry no body this package reads.
- Batch requests (`batch/calendar/v3`): the description names the address and no operation.
- Signing in: the client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one, for the scope `https://www.googleapis.com/auth/calendar` or a narrower one.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/calendar.v3.json`](https://github.com/googleapis/discovery-artifact-manager/blob/master/discoveries/calendar.v3.json) of googleapis/discovery-artifact-manager, unchanged by us. The weekly update copies it again, so the history of the file says when its copy was made. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.
