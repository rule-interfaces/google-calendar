public import Google_Calendar

extension Google.Calendar.API {
    public enum Laws {}
}

extension Google.Calendar.API.Laws {
    public static func reads(_ call: Google.Calendar.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Calendar.API.router)
    }
}
