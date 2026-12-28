# google-calendar

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

The Google Calendar API in Swift, generated from Google's discovery document.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-calendar", branch: "main")`
- `.product(name: "Google Calendar", package: "google-calendar")`
- `.product(name: "Google Calendar HTTP Client", package: "google-calendar")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Calendar Test Support", package: "google-calendar")`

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

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/calendar.v3.json`](https://github.com/googleapis/discovery-artifact-manager/blob/cd22e271ccf49cf7b237ed6b74b357069da70b12/discoveries/calendar.v3.json) of googleapis/discovery-artifact-manager, revision 20261207, unchanged. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google Calendar Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
