/// Offices a resident may be referred to, with their address and phone number
/// (Catbalogan City, as given by the barangay). Shown on the results of the
/// "Where should I report?" guide.
class OfficeContact {
  const OfficeContact({
    required this.name,
    required this.address,
    required this.phone,
    required this.mapQuery,
  });

  final String name;
  final String address;

  /// As shown to the resident, e.g. "(055) 832 5778".
  final String phone;

  /// What Google Maps searches for. Exact coordinates ("11.7766,124.8843")
  /// put the pin on the building itself; a location code or an address is
  /// only as accurate as Google's own search.
  final String mapQuery;

  /// The number for the phone app: digits only.
  String get dialNumber => phone.replaceAll(RegExp(r'[^0-9+]'), '');

  Uri get mapUri => Uri.https('www.google.com', '/maps/search/', {
    'api': '1',
    'query': mapQuery,
  });
}

const _policeAddress =
    '591 Del Rosario Street, Catbalogan City Proper, Catbalogan City, 6700 Samar';
const _policePhone = '0905 310 7114';
const _policeMap = '11.776699,124.880532';

const _hallAddress = '5th St, Catbalogan City Proper, Catbalogan City, Samar';
const _hallPhone = '0909 708 7624';
const _hallMap = '11.779925,124.883974';

class ReportContacts {
  static const barangayHall = OfficeContact(
    name: 'Barangay Muñoz Barangay Hall',
    address: _hallAddress,
    phone: _hallPhone,
    mapQuery: _hallMap,
  );

  static const vawDesk = OfficeContact(
    name: 'Barangay VAW Desk (Barangay Muñoz Barangay Hall)',
    address: _hallAddress,
    phone: _hallPhone,
    mapQuery: _hallMap,
  );

  static const cityPolice = OfficeContact(
    name: 'Catbalogan City Police Station',
    address: _policeAddress,
    phone: _policePhone,
    mapQuery: _policeMap,
  );

  static const womenChildrenDesk = OfficeContact(
    name:
        'PNP Women and Children Protection Desk (Catbalogan City Police Station)',
    address: _policeAddress,
    phone: _policePhone,
    mapQuery: _policeMap,
  );

  static const antiCybercrime = OfficeContact(
    name: 'PNP Anti-Cybercrime Group (Catbalogan City Police Station)',
    address: _policeAddress,
    phone: _policePhone,
    mapQuery: _policeMap,
  );

  static const dole = OfficeContact(
    name: 'Department of Labor and Employment (DOLE)',
    address:
        '3rd Floor, Tia Anita\'s Bldg., Brgy. Mabini, Catbalogan City, Samar',
    phone: '(055) 832 5778',
    mapQuery: '11.777537,124.883710',
  );

  static const dar = OfficeContact(
    name: 'Department of Agrarian Reform (DAR)',
    address:
        'Yuna Bldg., San Francisco Street corner Taft Avenue, Brgy. 7, Catbalogan City, 6700 Samar',
    phone: '(055) 543 9620',
    mapQuery: '11.773479,124.883058',
  );

  static const dti = OfficeContact(
    name: 'Department of Trade and Industry (DTI)',
    address:
        'WSM Building, Del Rosario Extension corner McKinley Street, Catbalogan City, 6700 Samar',
    phone: '(055) 251 2196',
    mapQuery: '11.778341,124.880133',
  );

  static const nbi = OfficeContact(
    name: 'National Bureau of Investigation (NBI)',
    address: 'Imelda Rd, Catbalogan City Proper, Catbalogan City, Samar',
    phone: '(055) 251 5984',
    mapQuery: 'QVFP+X92 Catbalogan City, Samar',
  );

  static const court = OfficeContact(
    name: 'Municipal Trial Court in Cities (MTCC), Catbalogan',
    address:
        'Arteche Blvd, Catbalogan City Proper, Catbalogan City, 6700 Samar',
    phone: '0925 888 6873',
    // Same building as PAO (Hall of Justice); this search finds it exactly.
    mapQuery: 'Hall of Justice, Arteche Blvd, Catbalogan City, Samar',
  );

  static const pao = OfficeContact(
    name: 'Public Attorney\'s Office (PAO)',
    address:
        'Hall of Justice Building, Arteche Blvd, Catbalogan City, 6700 Samar',
    phone: '(055) 544 3407',
    mapQuery: 'Hall of Justice, Arteche Blvd, Catbalogan City, Samar',
  );
}
