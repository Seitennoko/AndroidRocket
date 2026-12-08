import 'package:fl_clash/enum/enum.dart';

/// Group names the Shadowrocket-style chain layer generates. They are
/// select groups, so the core treats them like any profile group.
const shadowIspGroupName = 'ISP';
const shadowFrontGroupName = '前置';
const shadowMasterGroupName = '總開關';

/// Policy groups Shadowrocket has no concept of: its server list shows
/// plain nodes only, so these never render on the home screen and are
/// never offered as a front proxy.
bool isPolicyGroupType(String type) {
  GroupType? parsed;
  try {
    parsed = GroupType.parse(type);
  } on UnimplementedError {
    parsed = GroupTypeExtension.getGroupType(type);
  }
  return switch (parsed) {
    GroupType.URLTest ||
    GroupType.Fallback ||
    GroupType.LoadBalance ||
    GroupType.Relay => true,
    _ => false,
  };
}

/// Whether a group type is a plain selector the home list can show.
bool isHomeGroupType(GroupType type) => type == GroupType.Selector;
