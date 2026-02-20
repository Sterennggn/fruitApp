import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) var dismiss
    @AppStorage("isOnboardingCompleted") var isOnboardingCompleted = true

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 16) {

                    GroupBox(label: SettingsSectionLabel(text: "Fructus", systemImage: "info.circle")) {
                        Divider().padding(.vertical, 4)
                        HStack(alignment: .center, spacing: 12) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.green)
                                    .frame(width: 80, height: 80)
                                Image(systemName: "leaf.fill")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 40, height: 40)
                                    .foregroundColor(.white)
                            }
                            Text("Most fruits are naturally low in fat, sodium, and calories. None have cholesterol. Fruits are sources of many essential nutrients, including potassium, dietary fiber, vitamins, and much more.")
                                .font(.footnote)
                        }
                    }

                    GroupBox(label: SettingsSectionLabel(text: "Customization", systemImage: "paintbrush")) {
                        Divider().padding(.vertical, 4)
                        Text("If you wish, you can restart the application by toggle the switch in this box. That way it starts the onboarding process and you will see the welcome screen again.")
                            .font(.footnote)
                            .padding(.bottom, 8)

                        Toggle(isOn: Binding(
                            get: { !isOnboardingCompleted },
                            set: { isOnboardingCompleted = !$0 }
                        )) {
                            Text("RESTART")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.secondary)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(8)
                    }

                    GroupBox(label: SettingsSectionLabel(text: "Application", systemImage: "apps.iphone")) {
                        Divider().padding(.vertical, 4)
                        SettingsRowView(name: "Developer", content: "Sté / Sterenn")
                        Divider()
                        SettingsRowView(name: "Designer", content: "Sterenn Gougeon")
                        Divider()
                        SettingsRowView(name: "Compatibility", content: "iOS 17")
                        Divider()
                        HStack {
                            Text("Website")
                                .foregroundColor(.secondary)
                            Spacer()
                            Link(destination: URL(string: "https://swiftuimasterclass.com")!) {
                                HStack(spacing: 4) {
                                    Text("SwiftUI Masterclass")
                                    Image(systemName: "arrow.up.right.square")
                                        .imageScale(.small)
                                }
                            }
                        }
                        .font(.footnote)
                    }

                }
                .padding()
            }
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                    }
                }
            }
        }
    }
}

struct SettingsSectionLabel: View {
    let text: String
    let systemImage: String

    var body: some View {
        HStack {
            Text(text.uppercased())
                .fontWeight(.bold)
            Spacer()
            Image(systemName: systemImage)
        }
    }
}

struct SettingsRowView: View {
    let name: String
    let content: String

    var body: some View {
        HStack {
            Text(name)
                .foregroundColor(.secondary)
            Spacer()
            Text(content)
                .fontWeight(.semibold)
        }
        .font(.footnote)
    }
}
