public import Google_Calendar

extension Google.Calendar.API.Colors {
    public enum Laws {}
}

extension Google.Calendar.API.Colors.Laws {
    public static func reads(_ call: Google.Calendar.API.Colors.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Calendar.API.Colors.router)
    }
}
