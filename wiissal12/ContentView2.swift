import SwiftUI
// MARK: - Design Tokens (edit these to tweak the look)
struct GuideTheme2 {
    static let pageBg      = Color(#colorLiteral(red: 0.9564238191, green: 0.9365870357, blue: 0.9369435906, alpha: 1)) //off-white
    static let titleColor  = Color(#colorLiteral(red: 0.06471399963, green: 0.3305492997, blue: 0.2188067138, alpha: 1)) // teal-ish
    static let accent      = Color(#colorLiteral(red: 0.06471399963, green: 0.3305492997, blue: 0.2188067138, alpha: 1)) // teal-ish
    static let cardBg      = Color(#colorLiteral(red: 0.8003297448, green: 0.6778199077, blue: 0.8510605693, alpha: 1)) // teal-ish  Color(.secondarySystemBackground)
    static let bulletColor = Color(#colorLiteral(red: 0.06471399963, green: 0.3305492997, blue: 0.2188067138, alpha: 1))
    static let divider     = Color(#colorLiteral(red: 0.5058823824, green: 0.5058823824, blue: 0.5058823824, alpha: 1))
    static let greetingColor = Color (#colorLiteral(red: 0.6218791604, green: 0.4186861515, blue: 0.7074754834, alpha: 1)) //dark-blue
    enum AppFont {
        static let ChakraBold = "ChakraPetch-Bold"
        
    }
    static let cornerRadius: CGFloat = 16
    static let cardShadow: CGFloat = 6
}

struct ContentView2: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                
                VStack(alignment: .leading, spacing: 24) {
                    
                    // Top bar
                    HStack {
                        Image(systemName: "chevron.left")
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(GuideTheme2.titleColor)
                       
                    }
                    .padding(.top, 4)
                    
                    // Title & subtitle
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Social Events")
                            .font(.system(size: 44, weight: .black, design: .rounded))
                            .foregroundStyle(GuideTheme2.titleColor)
                            .lineLimit(2)
                            .minimumScaleFactor(0.8)
                        
                        Text("Dress Code")
                            .foregroundColor(GuideTheme2.greetingColor)
                            .font(.title3.weight(.semibold))
                            
                    }
                    
                    // Do / Don't card
                    DoDontCard2()
                    StaticDots2()
                        .frame(maxWidth: .infinity)     .padding(.top, 8)
                    
                    
                    // Common Practices
                    SectionHeader("Common Practices")
                        .foregroundColor(GuideTheme2.titleColor)
                    BulletList(items: [
                        #"Wearing the abaya for women is a common social practice that reflects respect."#,
                        "It is customary for men to wear a white thobe or neutral-colored clothing in their daily life.",
                        "Women often greet with verbal acknowledgment or a nod unless familiar.",
                        "At family gatherings, a modest appearance shows goodwill and appreciation."
                    ])
                    
                    // Friendly Advice
                    SectionHeader("Friendly Advice")
                        .foregroundColor(GuideTheme2.titleColor)
                    BulletList(items: [
                        "People understand cultural differences, but they appreciate when you try to adapt to local customs.",
                        
                        "If you’re unsure about what to wear, observe what others are wearing around you and follow the same style."

                    ])
                    
                    Spacer(minLength: 32)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 24)
            }
            .background(
                GuideTheme2.pageBg)
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Components

struct DoDontCard2: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            // Subtle top rule for spacing
            Rectangle()
                .fill(GuideTheme2.divider)
                .fill(Color(UIColor.separator))
                .frame(height: 1)
                .opacity(0)
            
            HStack(alignment: .top, spacing: 0) {
                
                // DO column
                VStack(alignment: .leading, spacing: 8) {
                    Text("DO")
                        .foregroundStyle(GuideTheme2.titleColor)
                        .font(.headline.smallCaps())
                    // system accent
                    Text("Wear modest and simple clothes; such as shirts or a thobe for men, and an abaya or loose-fitting outfits for women.")
                        .font(.callout)
                        .foregroundStyle(.primary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.trailing, 16)
                
                // Vertical divider
                Rectangle()
                    .fill(GuideTheme2.divider)
                    .frame(width: 1)
                    .padding(.vertical, 6)
                
                
                // DON'T DO column
                VStack(alignment: .leading, spacing: 8) {
                    Text("DON’T DO")
                        .foregroundStyle(GuideTheme2.titleColor)
                        .font(.headline.smallCaps())
                    // system accent
                    Text("Don’t wear shorts or jeans at formal social occasions.")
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
            GuideTheme2.cardBg,
            in: RoundedRectangle(cornerRadius: 16, style: .continuous)
        )
        
        
        .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 2)
    }
}

struct SectionHeader2: View {
    let title: String
    init(_ title: String) { self.title = title }
    var body: some View {
        Text(title)
            .font(.title3.weight(.semibold))
            .foregroundStyle(.primary)
            .padding(.top, 4)
    }
}
struct StaticDots2: View {
    let count: Int = 3
    let activeIndex: Int = 0
    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<count, id: \.self) { i in
                Circle()
                    .fill(i == activeIndex ? GuideTheme2.greetingColor : GuideTheme2.greetingColor.opacity(0.3))
                    .frame(width: 8, height: 8)
            }
        }
    }
}


struct BulletList2: View {
    let items: [String]
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(items, id: \.self) { item in
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "diamond.fill")
                        .font(.caption)
                        .foregroundStyle(GuideTheme2.bulletColor)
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



#Preview { ContentView2() }

