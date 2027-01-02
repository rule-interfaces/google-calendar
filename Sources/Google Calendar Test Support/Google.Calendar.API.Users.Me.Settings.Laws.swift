public import Google_Calendar

extension Google.Calendar.API.Users.Me.Settings {
    public enum Laws {}
}

extension Google.Calendar.API.Users.Me.Settings.Laws {
    public static func reads(_ call: Google.Calendar.API.Users.Me.Settings.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Calendar.API.Users.Me.Settings.router)
    }
}
