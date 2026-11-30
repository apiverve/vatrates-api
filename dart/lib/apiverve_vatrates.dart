/// VAT Rates API client for Dart/Flutter
///
/// VAT Rates is a European VAT rates API: send a two-letter country code and get the current VAT rates for that country as JSON, with the full standard, reduced, super-reduced and parking set for EU members plus the UK, and standard VAT/GST rates for non-EU countries such as Switzerland, Norway, Canada, India, Japan, Australia, Singapore, the UAE, Saudi Arabia and Turkey. Paid plans add historical rates by date and regional exceptions by postcode.
///
/// For more information, visit: https://apiverve.com/marketplace/vatrates?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_vatrates;

export 'src/client.dart';
export 'src/models.dart';
