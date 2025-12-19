//
//  DashboardView.swift
//  hisab
//
//  Created by vikram on 12/19/25.
//

import SwiftUI

/// Main dashboard showing balance overview and recent activity
struct DashboardView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Hero Balance Card
                balanceCard
                
                // Quick Stats
                HStack(spacing: 16) {
                    statCard(title: "You Owe", amount: "$142.50", color: .nebulaMagenta)
                    statCard(title: "Owed to You", amount: "$287.80", color: .plasmaCyan)
                }
                
                // Recent Activity Section
                recentActivitySection
                
                Spacer(minLength: 100)
            }
            .padding(20)
        }
        .scrollIndicators(.hidden)
    }
    
    // MARK: - Balance Card
    
    private var balanceCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Total Balance")
                .captionText()
                .foregroundColor(.starlightWhite.opacity(0.6))
            
            Text("+$145.30")
                .displayText()
                .foregroundColor(.plasmaCyan)
            
            HStack {
                Circle()
                    .fill(.plasmaCyan)
                    .frame(width: 8, height: 8)
                
                Text("Net Positive")
                    .bodyText()
                    .foregroundColor(.starlightWhite.opacity(0.8))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(24)
        .hissabGlass()
    }
    
    // MARK: - Stat Cards
    
    private func statCard(title: String, amount: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .captionText()
                .foregroundColor(.starlightWhite.opacity(0.6))
            
            Text(amount)
                .font(.system(size: 28, weight: .light, design: .rounded))
                .tracking(-0.5)
                .foregroundColor(color)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .hissabGlass(cornerRadius: 16, opacity: 0.5)
    }
    
    // MARK: - Recent Activity
    
    private var recentActivitySection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Recent Activity")
                .headerText()
                .foregroundColor(.starlightWhite)
                .padding(.horizontal, 4)
            
            VStack(spacing: 12) {
                activityRow(
                    merchant: "Starbucks",
                    amount: "$14.50",
                    participants: 3,
                    date: "Today"
                )
                
                activityRow(
                    merchant: "Uber",
                    amount: "$28.90",
                    participants: 2,
                    date: "Yesterday"
                )
                
                activityRow(
                    merchant: "Whole Foods",
                    amount: "$156.32",
                    participants: 4,
                    date: "Dec 17"
                )
            }
        }
    }
    
    private func activityRow(merchant: String, amount: String, participants: Int, date: String) -> some View {
        HStack(spacing: 16) {
            // Merchant Icon
            Circle()
                .fill(
                    LinearGradient(
                        colors: [.plasmaCyan.opacity(0.3), .plasmaCyan.opacity(0.1)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 44, height: 44)
                .overlay(
                    Image(systemName: "cart.fill")
                        .foregroundColor(.plasmaCyan)
                        .font(.system(size: 18))
                )
            
            // Transaction Info
            VStack(alignment: .leading, spacing: 4) {
                Text(merchant)
                    .bodyText()
                    .foregroundColor(.starlightWhite)
                
                HStack(spacing: 6) {
                    Image(systemName: "person.2.fill")
                        .font(.system(size: 10))
                    Text("\(participants) people")
                        .font(.hissabCaption)
                }
                .foregroundColor(.starlightWhite.opacity(0.6))
            }
            
            Spacer()
            
            // Amount & Date
            VStack(alignment: .trailing, spacing: 4) {
                Text(amount)
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundColor(.starlightWhite)
                
                Text(date)
                    .font(.hissabCaption)
                    .foregroundColor(.starlightWhite.opacity(0.6))
            }
        }
        .padding(16)
        .hissabGlass(cornerRadius: 16, opacity: 0.4)
    }
}

#Preview {
    ZStack {
        AuroraMesh()
        DashboardView()
    }
}
