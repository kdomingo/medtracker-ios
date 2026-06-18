import Foundation

public protocol SuggestionRepository {
    func getSuggestions(query: String) async throws -> [MedicationSuggestion]
}
