import SwiftUI
// MARK: - Design Tokens (edit these to tweak the look)
struct GuideTheme {
    static let pageBg      = Color(#colorLiteral(red: 0.9564238191, green: 0.9365870357, blue: 0.9369435906, alpha: 1)) //off-white
    static let titleColor  = Color(#colorLiteral(red: 0.06471399963, green: 0.3305492997, blue: 0.2188067138, alpha: 1)) // teal-ish
    static let accent      = Color(#colorLiteral(red: 0.06471399963, green: 0.3305492997, blue: 0.2188067138, alpha: 1)) // teal-ish
    static let cardBg      = Color(#colorLiteral(red: 0.8222181797, green: 0.9126205444, blue: 1, alpha: 1)) // teal-ish  Color(.secondarySystemBackground)
    static let bulletColor = Color(#colorLiteral(red: 0.06471399963, green: 0.3305492997, blue: 0.2188067138, alpha: 1))
    static let divider     = Color(#colorLiteral(red: 0.5058823824, green: 0.5058823824, blue: 0.5058823824, alpha: 1))
    static let greetingColor = Color (#colorLiteral(red: 0.3292095661, green: 0.5066401958, blue: 0.6690899134, alpha: 1)) //dark-blue
    enum AppFont {
        static let ChakraBold = "ChakraPetch-Bold"
        
    }
    static let cornerRadius: CGFloat = 16
    static let cardShadow: CGFloat = 6
}

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                
                VStack(alignment: .leading, spacing: 24) {
                    
                    // Top bar
                    HStack {
                        Image(systemName: "chevron.left")
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(GuideTheme.titleColor)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(GuideTheme.titleColor)
                    }
                    .padding(.top, 4)
                    
                    // Title & subtitle
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Public Spaces")
                            .font(.system(size: 44, weight: .black, design: .rounded))
                            .foregroundStyle(GuideTheme.titleColor)
                            .foregroundStyle(.primary)
                            .lineLimit(2)
                            .minimumScaleFactor(0.8)
                        
                        Text("Greeting Etiquette")
                            .foregroundColor(GuideTheme.greetingColor)
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(.secondary)
                    }
                    
                    // Do / Don't card
                    DoDontCard()
                    StaticDots()
                        .frame(maxWidth: .infinity)     .padding(.top, 8)
                    
                    
                    // Common Practices
                    SectionHeader("Common Practices")
                        .foregroundColor(GuideTheme.titleColor)
                    BulletList(items: [
                        #"Greetings usually begin with “Salam Alaikum” (peace be upon you)."#,
                        "Men greet men with a handshake or nose-to-nose gesture in some tribes.",
                        "Women often greet with verbal acknowledgment or a nod unless familiar.",
                        "Religious or formal greetings are appreciated, even from non-Muslims."
                    ])
                    
                    // Friendly Advice
                    SectionHeader("Friendly Advice")
                        .foregroundColor(GuideTheme.titleColor)
                    BulletList(items: [
                        "When in doubt, wait and mirror the other person’s greeting.",
                        #"A warm “Salam” goes a long way; tone matters more than words."#,
                        "Respect personal space and body language cues."
                    ])
                    
                    Spacer(minLength: 32)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 24)
            }
            .background(
                GuideTheme.pageBg)
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Components

struct DoDontCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            // Subtle top rule for spacing
            Rectangle()
                .fill(GuideTheme.divider)
                .fill(Color(UIColor.separator))
                .frame(height: 1)
                .opacity(0)
            
            HStack(alignment: .top, spacing: 0) {
                
                // DO column
                VStack(alignment: .leading, spacing: 8) {
                    Text("DO")
                        .foregroundStyle(GuideTheme.titleColor)
                        .font(.headline.smallCaps())
                    // system accent
                    Text("Greet with a smile and a handshake if appropriate.\n(same gender)")
                        .font(.callout)
                        .foregroundStyle(.primary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.trailing, 16)
                
                // Vertical divider
                Rectangle()
                    .fill(GuideTheme.divider)
                    .frame(width: 1)
                    .padding(.vertical, 6)
                
                
                // DON'T DO column
                VStack(alignment: .leading, spacing: 8) {
                    Text("DON’T DO")
                        .foregroundStyle(GuideTheme.titleColor)
                        .font(.headline.smallCaps())
                    // system accent
                    Text("Avoid initiating physical\ncontact with the opposite\ngender")
                        .font(.callout)
                        .foregroundStyle(.primary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading, 16)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            GuideTheme.cardBg,
            in: RoundedRectangle(cornerRadius: 16, style: .continuous)
        )
        
        
        .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 2)
    }
}

struct SectionHeader: View {
    let title: String
    init(_ title: String) { self.title = title }
    var body: some View {
        Text(title)
            .font(.title3.weight(.semibold))
            .foregroundStyle(.primary)
            .padding(.top, 4)
    }
}
struct StaticDots: View {
    let count: Int = 3
    let activeIndex: Int = 0
    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<count, id: \.self) { i in
                Circle()
                    .fill(i == activeIndex ? GuideTheme.greetingColor : GuideTheme.greetingColor.opacity(0.3))
                    .frame(width: 8, height: 8)
            }
        }
    }
}


struct BulletList: View {
    let items: [String]
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(items, id: \.self) { item in
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "diamond.fill")
                        .font(.caption)
                        .foregroundStyle(GuideTheme.bulletColor)
                        .padding(.top, 5)
                    Text(item)
                        .font(.body)
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .padding(.leading, 2)
    }
}



#Preview { ContentView() }

