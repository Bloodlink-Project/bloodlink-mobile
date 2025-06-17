enum ComponentType {
  wholeBlood(name: 'Whole Blood'),
  rbc(name: 'Packed Red Cells (RBCs)'),
  ffp(name: 'Plasma (FFP)'),
  platelets(name: 'Platelets'),
  cryoprecipitate(name: 'Cryoprecipitate'),
  wbc(name: 'Granulocytes (WBCs)'),
  unknown(name: 'Unknown');

  final String name;

  const ComponentType({required this.name});

  static ComponentType fromJson(String? json) {
    switch (json) {
      case 'Whole Blood':
        return wholeBlood;
      case 'Packed Red Cells (RBCs)':
        return rbc;
      case 'Plasma (FFP)':
        return ffp;
      case 'Platelets':
        return platelets;
      case 'Cryoprecipitate':
        return cryoprecipitate;
      case 'Granulocytes (WBCs)':
        return wbc;
      default:
        return unknown;
    }
  }

  static String toJson(ComponentType? componentType) {
    if (componentType == null) {
      return unknown.name;
    }
    return componentType.name;
  }
}
