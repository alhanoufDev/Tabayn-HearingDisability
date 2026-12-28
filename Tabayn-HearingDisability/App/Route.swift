/// أسماء الشاشات للتنقل
enum Route: Hashable {
    case phrases(Place)
    case showToStaff(ShowToStaffModel)
    case staffReply(String)
}
