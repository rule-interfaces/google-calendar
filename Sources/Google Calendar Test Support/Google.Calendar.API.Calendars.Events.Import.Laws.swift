public import Google_Calendar

extension Google.Calendar.API.Calendars.Events.Import {
    public enum Laws {}
}

extension Google.Calendar.API.Calendars.Events.Import.Laws {
    public static func reads(_ call: Google.Calendar.API.Calendars.Events.Import.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Calendar.API.Calendars.Events.Import.router)
    }
}
