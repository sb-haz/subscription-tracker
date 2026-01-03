//
//  ServiceDefinitions.swift
//  subscriptiontracker
//
//  Created by Hasan on 03/01/2026.
//

import Foundation

struct ServiceDefinition {
    let name: String
    let category: String
}

struct ServiceDefinitions {
    static let common: [ServiceDefinition] = [
        // Streaming
        ServiceDefinition(name: "Netflix", category: "Streaming"),
        ServiceDefinition(name: "Disney+", category: "Streaming"),
        ServiceDefinition(name: "Amazon Prime Video", category: "Streaming"),
        ServiceDefinition(name: "HBO Max", category: "Streaming"),
        ServiceDefinition(name: "Apple TV+", category: "Streaming"),
        ServiceDefinition(name: "Hulu", category: "Streaming"),
        ServiceDefinition(name: "Paramount+", category: "Streaming"),
        ServiceDefinition(name: "Peacock", category: "Streaming"),
        ServiceDefinition(name: "Now TV", category: "Streaming"),
        ServiceDefinition(name: "BritBox", category: "Streaming"),
        ServiceDefinition(name: "Crunchyroll", category: "Streaming"),
        ServiceDefinition(name: "Discovery+", category: "Streaming"),
        ServiceDefinition(name: "Showtime", category: "Streaming"),
        ServiceDefinition(name: "Starz", category: "Streaming"),

        // Music
        ServiceDefinition(name: "Spotify", category: "Music"),
        ServiceDefinition(name: "Apple Music", category: "Music"),
        ServiceDefinition(name: "YouTube Music", category: "Music"),
        ServiceDefinition(name: "Amazon Music", category: "Music"),
        ServiceDefinition(name: "Tidal", category: "Music"),
        ServiceDefinition(name: "Deezer", category: "Music"),

        // Cloud Storage
        ServiceDefinition(name: "iCloud+", category: "Cloud Storage"),
        ServiceDefinition(name: "Google One", category: "Cloud Storage"),
        ServiceDefinition(name: "Dropbox", category: "Cloud Storage"),
        ServiceDefinition(name: "OneDrive", category: "Cloud Storage"),
        ServiceDefinition(name: "pCloud", category: "Cloud Storage"),

        // Productivity
        ServiceDefinition(name: "Microsoft 365", category: "Productivity"),
        ServiceDefinition(name: "Google Workspace", category: "Productivity"),
        ServiceDefinition(name: "Notion", category: "Productivity"),
        ServiceDefinition(name: "Evernote", category: "Productivity"),
        ServiceDefinition(name: "Claude", category: "Productivity"),
        ServiceDefinition(name: "ChatGPT Plus", category: "Productivity"),
        ServiceDefinition(name: "Grammarly", category: "Productivity"),
        ServiceDefinition(name: "Todoist", category: "Productivity"),

        // Software
        ServiceDefinition(name: "Adobe Creative Cloud", category: "Software"),
        ServiceDefinition(name: "GitHub", category: "Software"),
        ServiceDefinition(name: "Cursor", category: "Software"),
        ServiceDefinition(name: "Figma", category: "Software"),
        ServiceDefinition(name: "Canva Pro", category: "Software"),
        ServiceDefinition(name: "Sketch", category: "Software"),
        ServiceDefinition(name: "NordVPN", category: "Software"),
        ServiceDefinition(name: "ExpressVPN", category: "Software"),
        ServiceDefinition(name: "Surfshark", category: "Software"),
        ServiceDefinition(name: "1Password", category: "Software"),
        ServiceDefinition(name: "LastPass", category: "Software"),
        ServiceDefinition(name: "Dashlane", category: "Software"),
        ServiceDefinition(name: "Zoom Pro", category: "Software"),
        ServiceDefinition(name: "Slack", category: "Software"),
        ServiceDefinition(name: "Dropbox Business", category: "Software"),
        ServiceDefinition(name: "Mailchimp", category: "Software"),

        // Gaming
        ServiceDefinition(name: "PlayStation Plus", category: "Gaming"),
        ServiceDefinition(name: "Xbox Game Pass", category: "Gaming"),
        ServiceDefinition(name: "Nintendo Switch Online", category: "Gaming"),
        ServiceDefinition(name: "EA Play", category: "Gaming"),
        ServiceDefinition(name: "Ubisoft+", category: "Gaming"),

        // Entertainment
        ServiceDefinition(name: "YouTube Premium", category: "Entertainment"),
        ServiceDefinition(name: "Audible", category: "Entertainment"),
        ServiceDefinition(name: "Kindle Unlimited", category: "Entertainment"),
        ServiceDefinition(name: "ESPN+", category: "Entertainment"),
        ServiceDefinition(name: "DAZN", category: "Entertainment"),
        ServiceDefinition(name: "NFL Game Pass", category: "Entertainment"),
        ServiceDefinition(name: "NBA League Pass", category: "Entertainment"),
        ServiceDefinition(name: "WWE Network", category: "Entertainment"),
        ServiceDefinition(name: "Twitch Turbo", category: "Entertainment"),
        ServiceDefinition(name: "Patreon", category: "Entertainment"),
        ServiceDefinition(name: "OnlyFans", category: "Entertainment"),

        // News
        ServiceDefinition(name: "New York Times", category: "News"),
        ServiceDefinition(name: "The Economist", category: "News"),
        ServiceDefinition(name: "Medium", category: "News"),
        ServiceDefinition(name: "Wall Street Journal", category: "News"),
        ServiceDefinition(name: "Washington Post", category: "News"),

        // Fitness & Gyms
        ServiceDefinition(name: "Peloton", category: "Fitness"),
        ServiceDefinition(name: "Apple Fitness+", category: "Fitness"),
        ServiceDefinition(name: "Strava", category: "Fitness"),
        ServiceDefinition(name: "MyFitnessPal Premium", category: "Fitness"),
        ServiceDefinition(name: "Calm", category: "Fitness"),
        ServiceDefinition(name: "Headspace", category: "Fitness"),
        // UK Gyms
        ServiceDefinition(name: "PureGym", category: "Fitness"),
        ServiceDefinition(name: "The Gym Group", category: "Fitness"),
        ServiceDefinition(name: "David Lloyd", category: "Fitness"),
        ServiceDefinition(name: "Virgin Active", category: "Fitness"),
        ServiceDefinition(name: "Nuffield Health", category: "Fitness"),
        ServiceDefinition(name: "Fitness First", category: "Fitness"),
        ServiceDefinition(name: "Anytime Fitness UK", category: "Fitness"),
        ServiceDefinition(name: "Bannatyne", category: "Fitness"),
        ServiceDefinition(name: "Everyone Active", category: "Fitness"),
        ServiceDefinition(name: "Better Leisure", category: "Fitness"),
        // US Gyms
        ServiceDefinition(name: "Planet Fitness", category: "Fitness"),
        ServiceDefinition(name: "LA Fitness", category: "Fitness"),
        ServiceDefinition(name: "24 Hour Fitness", category: "Fitness"),
        ServiceDefinition(name: "Equinox", category: "Fitness"),
        ServiceDefinition(name: "Gold's Gym", category: "Fitness"),
        ServiceDefinition(name: "Crunch Fitness", category: "Fitness"),
        ServiceDefinition(name: "Anytime Fitness", category: "Fitness"),
        ServiceDefinition(name: "Life Time Fitness", category: "Fitness"),
        ServiceDefinition(name: "Orangetheory Fitness", category: "Fitness"),
        ServiceDefinition(name: "CrossFit", category: "Fitness"),
        ServiceDefinition(name: "SoulCycle", category: "Fitness"),
        ServiceDefinition(name: "Barry's Bootcamp", category: "Fitness"),

        // Food & Delivery
        ServiceDefinition(name: "Uber Eats Pass", category: "Food"),
        ServiceDefinition(name: "DoorDash DashPass", category: "Food"),
        ServiceDefinition(name: "Grubhub+", category: "Food"),
        ServiceDefinition(name: "HelloFresh", category: "Food"),
        ServiceDefinition(name: "Blue Apron", category: "Food"),
        ServiceDefinition(name: "Gousto", category: "Food"),
        ServiceDefinition(name: "Mindful Chef", category: "Food"),
        ServiceDefinition(name: "Deliveroo Plus", category: "Food"),
        ServiceDefinition(name: "Just Eat Premium", category: "Food"),
        ServiceDefinition(name: "EveryPlate", category: "Food"),
        ServiceDefinition(name: "Tesco Delivery Saver", category: "Food"),
        ServiceDefinition(name: "Sainsbury's Delivery Pass", category: "Food"),
        ServiceDefinition(name: "Ocado Smart Pass", category: "Food"),
        ServiceDefinition(name: "Asda Delivery Pass", category: "Food"),
        ServiceDefinition(name: "Amazon Fresh", category: "Food"),
        ServiceDefinition(name: "Instacart+", category: "Food"),

        // Car & Insurance
        ServiceDefinition(name: "AAA Membership", category: "Car"),
        ServiceDefinition(name: "RAC Breakdown Cover", category: "Car"),
        ServiceDefinition(name: "AA Breakdown Cover", category: "Car"),
        ServiceDefinition(name: "Green Flag", category: "Car"),
        ServiceDefinition(name: "Car Insurance", category: "Car"),
        ServiceDefinition(name: "Tesla Premium Connectivity", category: "Car"),
        ServiceDefinition(name: "Geico", category: "Car"),
        ServiceDefinition(name: "State Farm", category: "Car"),
        ServiceDefinition(name: "Progressive", category: "Car"),
        ServiceDefinition(name: "Allstate", category: "Car"),

        // Phone Bills - US
        ServiceDefinition(name: "Verizon", category: "Phone Bills"),
        ServiceDefinition(name: "AT&T", category: "Phone Bills"),
        ServiceDefinition(name: "T-Mobile", category: "Phone Bills"),
        ServiceDefinition(name: "Sprint", category: "Phone Bills"),
        ServiceDefinition(name: "Mint Mobile", category: "Phone Bills"),
        ServiceDefinition(name: "Cricket Wireless", category: "Phone Bills"),
        ServiceDefinition(name: "Metro by T-Mobile", category: "Phone Bills"),
        ServiceDefinition(name: "Boost Mobile", category: "Phone Bills"),
        ServiceDefinition(name: "Visible", category: "Phone Bills"),
        ServiceDefinition(name: "Google Fi", category: "Phone Bills"),
        // Phone Bills - UK
        ServiceDefinition(name: "VOXI", category: "Phone Bills"),
        ServiceDefinition(name: "Three", category: "Phone Bills"),
        ServiceDefinition(name: "EE", category: "Phone Bills"),
        ServiceDefinition(name: "O2", category: "Phone Bills"),
        ServiceDefinition(name: "Vodafone", category: "Phone Bills"),
        ServiceDefinition(name: "Giffgaff", category: "Phone Bills"),
        ServiceDefinition(name: "Virgin Mobile", category: "Phone Bills"),
        ServiceDefinition(name: "BT Mobile", category: "Phone Bills"),
        ServiceDefinition(name: "Sky Mobile", category: "Phone Bills"),
        ServiceDefinition(name: "Tesco Mobile", category: "Phone Bills"),
        ServiceDefinition(name: "Smarty", category: "Phone Bills"),
        ServiceDefinition(name: "iD Mobile", category: "Phone Bills"),
        ServiceDefinition(name: "Lebara", category: "Phone Bills"),
        ServiceDefinition(name: "Lycamobile", category: "Phone Bills"),
        // Phone Bills - Europe
        ServiceDefinition(name: "Orange", category: "Phone Bills"),
        ServiceDefinition(name: "Deutsche Telekom", category: "Phone Bills"),
        ServiceDefinition(name: "SFR", category: "Phone Bills"),
        ServiceDefinition(name: "Bouygues Telecom", category: "Phone Bills"),
        ServiceDefinition(name: "Free Mobile", category: "Phone Bills"),
        ServiceDefinition(name: "KPN", category: "Phone Bills"),
        ServiceDefinition(name: "Swisscom", category: "Phone Bills"),
        ServiceDefinition(name: "Telefonica", category: "Phone Bills"),
        ServiceDefinition(name: "Wind Tre", category: "Phone Bills"),

        // Dating Apps
        ServiceDefinition(name: "Tinder Gold", category: "Entertainment"),
        ServiceDefinition(name: "Tinder Plus", category: "Entertainment"),
        ServiceDefinition(name: "Tinder Platinum", category: "Entertainment"),
        ServiceDefinition(name: "Bumble Premium", category: "Entertainment"),
        ServiceDefinition(name: "Bumble Boost", category: "Entertainment"),
        ServiceDefinition(name: "Hinge+", category: "Entertainment"),
        ServiceDefinition(name: "Match.com", category: "Entertainment"),
        ServiceDefinition(name: "eHarmony", category: "Entertainment"),
        ServiceDefinition(name: "OkCupid Premium", category: "Entertainment"),
        ServiceDefinition(name: "Plenty of Fish Premium", category: "Entertainment"),
        ServiceDefinition(name: "Coffee Meets Bagel", category: "Entertainment"),
        ServiceDefinition(name: "The League", category: "Entertainment"),
        ServiceDefinition(name: "Raya", category: "Entertainment"),
        ServiceDefinition(name: "Grindr XTRA", category: "Entertainment"),
        ServiceDefinition(name: "Her Premium", category: "Entertainment"),

        // Travel
        ServiceDefinition(name: "Priority Pass", category: "Travel"),
        ServiceDefinition(name: "AAA Travel", category: "Travel"),
        ServiceDefinition(name: "Airbnb Plus", category: "Travel"),
    ]

    static func search(query: String) -> [ServiceDefinition] {
        guard !query.isEmpty else { return [] }

        return common.filter { service in
            service.name.lowercased().contains(query.lowercased())
        }
        .sorted { $0.name < $1.name }
        .prefix(5)
        .map { $0 }
    }
}
