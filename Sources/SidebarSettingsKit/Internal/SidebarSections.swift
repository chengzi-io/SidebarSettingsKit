/// The groups the sidebar shows: with search on and text in the field, each group keeps the
/// pages that match the search text, and a group left without pages is dropped.
func visibleSections<Page: SettingsPage>(
    _ sections: [SettingsPageSection<Page>],
    search: SidebarSettingsConfiguration.SearchMode,
    searchText: String
) -> [SettingsPageSection<Page>] {
    // A page's own matcher need not keep itself for a blank search, so it is not asked.
    guard search == .enabled,
        !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    else { return sections }
    return sections.compactMap { section in
        let pages = section.pages.filter { $0.matches(searchText: searchText) }
        guard !pages.isEmpty else { return nil }
        return SettingsPageSection(pages: pages)
    }
}
