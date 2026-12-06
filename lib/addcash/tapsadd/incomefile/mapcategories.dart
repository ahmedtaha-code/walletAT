import 'package:flutter/material.dart';

//++++++++++++++++++++++++++++++++++++++++++++
final List<IconData> paymentIcons = [
  Icons.account_balance_wallet,
  Icons.money,
  Icons.attach_money,
  Icons.credit_card,
  Icons.currency_bitcoin,
  Icons.savings,
  Icons.account_balance,
  Icons.storefront,
  Icons.receipt_long,
  Icons.monetization_on,
  Icons.price_change,
  Icons.card_giftcard,
  Icons.local_atm,
  Icons.wallet,
  Icons.phone_android,
  Icons.qr_code_scanner,
  Icons.request_quote,
  Icons.point_of_sale,
  Icons.paid,
  Icons.percent,
  Icons.trending_up,
  Icons.credit_score,
  Icons.assessment,
  Icons.swap_horiz,
  Icons.shopping_bag,
  Icons.contactless,
  Icons.currency_exchange,
  Icons.redeem,
  Icons.calculate,
  Icons.receipt,
  Icons.security,
  Icons.payments,
];

//++++++++++++++++++++++++++++++++++++++++++++
// final List account = ["cash1", "cridet", "cash"];

// Map xx = {"Food & Drinks":{"subcategories":[{"name":"Bar, cafe"},{"name":"Groceries"},{"name":"Restaurant, fast-food"}]}};
//++++++++++++++++++++++++++++++++++++++++++++

final Map<String, Map<String, dynamic>> categoriesData = {
  "Food & Drinks": {
    "color": Colors.orange,
    "icon": Icons.restaurant,
    "subcategories": [
      {"name": "Bar, cafe", "icon": Icons.local_bar},
      {"name": "Groceries", "icon": Icons.local_grocery_store},
      {"name": "Restaurant, fast-food", "icon": Icons.dinner_dining},
    ],
  },
  "Shopping": {
    "color": Colors.lightBlue,
    "icon": Icons.shopping_bag,
    "subcategories": [
      {"name": "Clothes & shoes", "icon": Icons.checkroom},
      {"name": "Drug-store, chemist", "icon": Icons.local_pharmacy},
      {"name": "Electronics, accessories", "icon": Icons.devices},
      {"name": "Free time", "icon": Icons.sentiment_satisfied},
      {"name": "Gifts, joy", "icon": Icons.card_giftcard},
      {"name": "Health and beauty", "icon": Icons.face},
      {"name": "Home, garden", "icon": Icons.villa},
      {"name": "Jewels, accessories", "icon": Icons.diamond},
      {"name": "Kids", "icon": Icons.child_care},
      {"name": "Pets, animals", "icon": Icons.pets},
      {"name": "Stationery, tools", "icon": Icons.architecture},
    ],
  },
  "Housing": {
    "color": Colors.amber,
    "icon": Icons.home,
    "subcategories": [
      {"name": "Energy, utilities", "icon": Icons.lightbulb},
      {"name": "Maintenance, repairs", "icon": Icons.build},
      {"name": "Mortgage", "icon": Icons.real_estate_agent},
      {"name": "Property insurance", "icon": Icons.home_work},
      {"name": "Rent", "icon": Icons.key},
      {"name": "Services", "icon": Icons.room_service},
    ],
  },
  "Transportation": {
    "color": Colors.blueGrey,
    "icon": Icons.directions_bus,
    "subcategories": [
      {"name": "Business trips", "icon": Icons.business_center},
      {"name": "Long distance", "icon": Icons.flight},
      {"name": "Public transport", "icon": Icons.directions_transit},
      {"name": "Taxi", "icon": Icons.local_taxi},
    ],
  },
  "Vehicle": {
    "color": Colors.purple,
    "icon": Icons.directions_car,
    "subcategories": [
      {"name": "Fuel", "icon": Icons.local_gas_station},
      {"name": "Leasing", "icon": Icons.monetization_on},
      {"name": "Parking", "icon": Icons.local_parking},
      {"name": "Rentals", "icon": Icons.key},
      {"name": "Vehicle insurance", "icon": Icons.badge},
      {"name": "Vehicle maintenance", "icon": Icons.build},
    ],
  },
  "Life & Entertainment": {
    "color": Colors.green,
    "icon": Icons.person,
    "subcategories": [
      {"name": "Active sport, fitness", "icon": Icons.fitness_center},
      {"name": "Alcohol, tobacco", "icon": Icons.local_drink},
      {"name": "Books, audio, subscriptions", "icon": Icons.menu_book},
      {"name": "Charity, gifts", "icon": Icons.card_giftcard},
      {"name": "Culture, sport events", "icon": Icons.stadium},
      {"name": "Education, development", "icon": Icons.school},
      {"name": "Health care, doctor", "icon": Icons.medical_services},
      {"name": "Hobbies", "icon": Icons.favorite},
      {"name": "Holiday, trips, hotels", "icon": Icons.holiday_village},
      {"name": "Life events", "icon": Icons.cake},
      {"name": "Lottery, gambling", "icon": Icons.casino},
      {"name": "TV, Streaming", "icon": Icons.tv},
      {"name": "Wellness, beauty", "icon": Icons.spa},
    ],
  },
  "Communication, PC": {
    "color": Colors.indigo,
    "icon": Icons.computer,
    "subcategories": [
      {"name": "Internet", "icon": Icons.wifi},
      {"name": "Phone, cell phone", "icon": Icons.phone},
      {"name": "Postal services", "icon": Icons.mail},
      {"name": "Software, apps, games", "icon": Icons.download_for_offline},
    ],
  },
  "Financial expenses": {
    "color": Colors.teal,
    "icon": Icons.monetization_on,
    "subcategories": [
      {"name": "Advisory", "icon": Icons.record_voice_over},
      {"name": "Charges, Fees", "icon": Icons.compare_arrows},
      {"name": "Child Support", "icon": Icons.monetization_on},
      {"name": "Fines", "icon": Icons.gavel},
      {"name": "Insurances", "icon": Icons.credit_card},
      {"name": "Loan, interests", "icon": Icons.payments},
      {"name": "Taxes", "icon": Icons.content_cut},
    ],
  },
  "Investments": {
    "color": Colors.pink,
    "icon": Icons.hub,
    "subcategories": [
      {"name": "Collections", "icon": Icons.zoom_in_map},
      {"name": "Financial investments", "icon": Icons.trending_up},
      {"name": "Realty", "icon": Icons.apartment},
      {"name": "Savings", "icon": Icons.savings},
      {"name": "Vehicles, chattels", "icon": Icons.directions_car},
    ],
  },
  "Income": {
    "color": Colors.amberAccent,
    "icon": Icons.savings,
    "subcategories": [
      {"name": "Checks, coupons", "icon": Icons.payment},
      {"name": "Child Support", "icon": Icons.child_care},
      {"name": "Dues & grants", "icon": Icons.verified},
      {"name": "Gifts", "icon": Icons.markunread_mailbox},
      {"name": "Interests, dividends", "icon": Icons.percent},
      {"name": "Lending, renting", "icon": Icons.download_for_offline},
      {"name": "Lottery, gambling", "icon": Icons.casino},
      {"name": "Refunds (tax, purchase)", "icon": Icons.replay},
      {"name": "Rental income", "icon": Icons.real_estate_agent},
      {"name": "Sale", "icon": Icons.output},
      {"name": "Wage, invoices", "icon": Icons.request_quote},
    ],
  },
  "Others": {
    "color": Colors.grey,
    "icon": Icons.menu,
    "subcategories": [
      {"name": "Missing", "icon": Icons.menu},
    ],
  },
};
