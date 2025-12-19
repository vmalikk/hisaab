import SwiftUI

struct DashboardView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Dashboard")
                .font(.system(size: 48, weight: .thin, design: .rounded))
                .tracking(-1.0)
                .foregroundStyle(Color.starlightWhite)
            
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(0..<3) { i in
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Expense #\(i + 1)")
                                    .font(.system(size: 16, weight: .regular, design: .rounded))
                                    .foregroundStyle(Color.starlightWhite)
                                Text("Pending")
                                    .font(.system(size: 12, weight: .medium, design: .rounded))
                                    .tracking(1.0)
                                    .foregroundStyle(Color.plasmaCyan)
                            }
                            Spacer()
                            Text("$14.50")
                                .font(.system(size: 24, weight: .light, design: .rounded))
                                .tracking(-0.5)
                                .foregroundStyle(Color.starlightWhite)
                        }
                        .padding()
                        .hissabGlass()
                    }
                }
            }
        }
        .padding()
    }
}
