//
//  ServiceDefinitions.swift
//  subscriptiontracker
//
//  Created by Hasan on 03/01/2026.
//

import Foundation
import SwiftUI

struct ServiceDefinition {
    let name: String
    let category: String
}

struct ServiceIcons {
    static func icon(for serviceName: String) -> String {
        let iconMap: [String: String] = [
            // Streaming
            "Netflix": "play.tv.fill",
            "Disney+": "play.tv.fill",
            "Amazon Prime Video": "play.tv.fill",
            "HBO Max": "play.tv.fill",
            "Apple TV+": "tv.fill",
            "Hulu": "play.tv.fill",
            "Paramount+": "play.tv.fill",
            "Peacock": "play.tv.fill",
            "Now TV": "play.tv.fill",
            "BritBox": "play.tv.fill",
            "Crunchyroll": "play.tv.fill",
            "Discovery+": "play.tv.fill",
            "Showtime": "play.tv.fill",
            "Starz": "play.tv.fill",
            "YouTube Premium": "play.rectangle.fill",

            // Music
            "Spotify": "music.note",
            "Apple Music": "music.note",
            "YouTube Music": "music.note",
            "Amazon Music": "music.note",
            "Tidal": "music.note",
            "Deezer": "music.note",

            // Cloud Storage
            "iCloud+": "icloud.fill",
            "Google One": "externaldrive.fill.badge.icloud",
            "Dropbox": "folder.fill",
            "OneDrive": "externaldrive.fill",
            "pCloud": "externaldrive.fill",

            // Productivity
            "Microsoft 365": "doc.text.fill",
            "Google Workspace": "doc.text.fill",
            "Notion": "note.text",
            "Evernote": "note.text",
            "Claude": "brain.head.profile",
            "ChatGPT Plus": "brain.head.profile",
            "Grammarly": "text.badge.checkmark",
            "Todoist": "checklist",

            // Software
            "Adobe Creative Cloud": "paintbrush.fill",
            "GitHub": "chevron.left.forwardslash.chevron.right",
            "Cursor": "cursorarrow.rays",
            "Figma": "square.on.circle.fill",
            "Canva Pro": "photo.fill",
            "Sketch": "pencil.and.outline",
            "NordVPN": "network",
            "ExpressVPN": "network",
            "Surfshark": "network",
            "1Password": "key.fill",
            "LastPass": "key.fill",
            "Dashlane": "key.fill",
            "Zoom Pro": "video.fill",
            "Slack": "message.fill",
            "Dropbox Business": "folder.fill.badge.gearshape",
            "Mailchimp": "envelope.fill",

            // Gaming
            "PlayStation Plus": "gamecontroller.fill",
            "Xbox Game Pass": "gamecontroller.fill",
            "Nintendo Switch Online": "gamecontroller.fill",
            "EA Play": "gamecontroller.fill",
            "Ubisoft+": "gamecontroller.fill",

            // Entertainment
            "Audible": "headphones",
            "Kindle Unlimited": "book.fill",
            "ESPN+": "sportscourt.fill",
            "DAZN": "sportscourt.fill",
            "NFL Game Pass": "football.fill",
            "NBA League Pass": "basketball.fill",
            "WWE Network": "figure.wrestling",
            "Twitch Turbo": "play.rectangle.fill",
            "Patreon": "heart.fill",
            "OnlyFans": "heart.circle.fill",

            // News
            "New York Times": "newspaper.fill",
            "The Economist": "newspaper.fill",
            "Medium": "newspaper.fill",
            "Wall Street Journal": "newspaper.fill",
            "Washington Post": "newspaper.fill",

            // Fitness & Gyms
            "Peloton": "figure.indoor.cycle",
            "Apple Fitness+": "figure.run",
            "Strava": "figure.run",
            "MyFitnessPal Premium": "chart.bar.fill",
            "Calm": "brain.head.profile",
            "Headspace": "brain.head.profile",
            "PureGym": "dumbbell.fill",
            "The Gym Group": "dumbbell.fill",
            "David Lloyd": "dumbbell.fill",
            "Virgin Active": "dumbbell.fill",
            "Nuffield Health": "dumbbell.fill",
            "Fitness First": "dumbbell.fill",
            "Anytime Fitness UK": "dumbbell.fill",
            "Anytime Fitness": "dumbbell.fill",
            "Bannatyne": "dumbbell.fill",
            "Everyone Active": "dumbbell.fill",
            "Better Leisure": "dumbbell.fill",
            "Planet Fitness": "dumbbell.fill",
            "LA Fitness": "dumbbell.fill",
            "24 Hour Fitness": "dumbbell.fill",
            "Equinox": "dumbbell.fill",
            "Gold's Gym": "dumbbell.fill",
            "Crunch Fitness": "dumbbell.fill",
            "Life Time Fitness": "dumbbell.fill",
            "Orangetheory Fitness": "dumbbell.fill",
            "CrossFit": "dumbbell.fill",
            "SoulCycle": "figure.indoor.cycle",
            "Barry's Bootcamp": "dumbbell.fill",

            // Food & Delivery
            "Uber Eats Pass": "bag.fill",
            "DoorDash DashPass": "bag.fill",
            "Grubhub+": "bag.fill",
            "HelloFresh": "takeoutbag.and.cup.and.straw.fill",
            "Blue Apron": "takeoutbag.and.cup.and.straw.fill",
            "Gousto": "takeoutbag.and.cup.and.straw.fill",
            "Mindful Chef": "takeoutbag.and.cup.and.straw.fill",
            "Deliveroo Plus": "bag.fill",
            "Just Eat Premium": "bag.fill",
            "EveryPlate": "takeoutbag.and.cup.and.straw.fill",
            "Tesco Delivery Saver": "cart.fill",
            "Sainsbury's Delivery Pass": "cart.fill",
            "Ocado Smart Pass": "cart.fill",
            "Asda Delivery Pass": "cart.fill",
            "Amazon Fresh": "cart.fill",
            "Instacart+": "cart.fill",

            // Car & Insurance
            "AAA Membership": "car.fill",
            "RAC Breakdown Cover": "car.fill",
            "AA Breakdown Cover": "car.fill",
            "Green Flag": "car.fill",
            "Car Insurance": "car.fill",
            "Tesla Premium Connectivity": "bolt.car.fill",
            "Geico": "shield.fill",
            "State Farm": "shield.fill",
            "Progressive": "shield.fill",
            "Allstate": "shield.fill",

            // Phone Bills
            "Verizon": "antenna.radiowaves.left.and.right",
            "AT&T": "antenna.radiowaves.left.and.right",
            "T-Mobile": "antenna.radiowaves.left.and.right",
            "Sprint": "antenna.radiowaves.left.and.right",
            "Mint Mobile": "antenna.radiowaves.left.and.right",
            "Cricket Wireless": "antenna.radiowaves.left.and.right",
            "Metro by T-Mobile": "antenna.radiowaves.left.and.right",
            "Boost Mobile": "antenna.radiowaves.left.and.right",
            "Visible": "antenna.radiowaves.left.and.right",
            "Google Fi": "antenna.radiowaves.left.and.right",
            "VOXI": "antenna.radiowaves.left.and.right",
            "Three": "antenna.radiowaves.left.and.right",
            "EE": "antenna.radiowaves.left.and.right",
            "O2": "antenna.radiowaves.left.and.right",
            "Vodafone": "antenna.radiowaves.left.and.right",
            "Giffgaff": "antenna.radiowaves.left.and.right",
            "Virgin Mobile": "antenna.radiowaves.left.and.right",
            "BT Mobile": "antenna.radiowaves.left.and.right",
            "Sky Mobile": "antenna.radiowaves.left.and.right",
            "Tesco Mobile": "antenna.radiowaves.left.and.right",
            "Smarty": "antenna.radiowaves.left.and.right",
            "iD Mobile": "antenna.radiowaves.left.and.right",
            "Lebara": "antenna.radiowaves.left.and.right",
            "Lycamobile": "antenna.radiowaves.left.and.right",
            "Orange": "antenna.radiowaves.left.and.right",
            "Deutsche Telekom": "antenna.radiowaves.left.and.right",
            "SFR": "antenna.radiowaves.left.and.right",
            "Bouygues Telecom": "antenna.radiowaves.left.and.right",
            "Free Mobile": "antenna.radiowaves.left.and.right",
            "KPN": "antenna.radiowaves.left.and.right",
            "Swisscom": "antenna.radiowaves.left.and.right",
            "Telefonica": "antenna.radiowaves.left.and.right",
            "Wind Tre": "antenna.radiowaves.left.and.right",

            // Dating Apps
            "Tinder Gold": "heart.fill",
            "Tinder Plus": "heart.fill",
            "Tinder Platinum": "heart.fill",
            "Bumble Premium": "heart.fill",
            "Bumble Boost": "heart.fill",
            "Hinge+": "heart.fill",
            "Match.com": "heart.fill",
            "eHarmony": "heart.fill",
            "OkCupid Premium": "heart.fill",
            "Plenty of Fish Premium": "heart.fill",
            "Coffee Meets Bagel": "heart.fill",
            "The League": "heart.fill",
            "Raya": "heart.fill",
            "Grindr XTRA": "heart.fill",
            "Her Premium": "heart.fill",

            // Travel
            "Priority Pass": "airplane",
            "AAA Travel": "airplane",
            "Airbnb Plus": "house.fill",
        ]

        return iconMap[serviceName] ?? ""
    }

    static func hasIcon(for serviceName: String) -> Bool {
        return !icon(for: serviceName).isEmpty
    }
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
