class NameBadges {
  static departmentLabel(department) { department || "Owner" }

  static idLabel(id) { id == null ? "" : "[%(id)] - " }

  static printNameBadge(id, name, department) {
    return "%(idLabel(id))%(name) - %(departmentLabel(department))"
  }

  static contact(mobile, office, email) { mobile || office || email || "no contact" }

  static badgeWidth(badge) {
    if (badge == null) return 0
    return badge.count + 4
  }
}
