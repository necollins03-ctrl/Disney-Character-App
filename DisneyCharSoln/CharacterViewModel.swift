//
//  CharacterViewModel.swift
//  DisneyCharSoln
//
//  Created by Nick Collins on 4/26/26.
//

import Foundation

@Observable
@MainActor

class CharacterViewModel {
    struct Returned: Codable {
        var info: Info
        var data: [DisneyCharacter]
    }
    
    struct Info: Codable {
        var nextPage: String?
    }
    
    var characters: [DisneyCharacter] = []
    var urlString = "https://api.disneyapi.dev/character"
    var isLoading = false
    
    func getData() async {
        guard urlString != "" else {return}
        guard !isLoading else {return}
        isLoading = true
        guard let url = URL(string: urlString) else {
            print("!!! error: could not create a URL from \(urlString)")
            isLoading = false
            return
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            do {
                let result = try JSONDecoder().decode(Returned.self, from: data)
                print("successful JSON decoding")
                characters += result.data // need this because paged JSON, and adding to the existing char array
                urlString = result.info.nextPage ?? "" // urlString will be empty when we've reached the last page
                isLoading = false
                
            } catch {
                print("JSON ERROR: could not decode JSON data from \(urlString)")
                isLoading = false
            }
        } catch {
            print("!!! error: could not access data from \(urlString). \(error.localizedDescription)")
            isLoading = false
        }
    }
    
    func loadNextIfNeeded(character: DisneyCharacter) async {
        guard let lastCharacter = characters.last else {return}
        // get the last character
        // in the array of already downloaded characters
        if character.id == lastCharacter.id {
            //the character i just loaded in is the
            // SAME as the last character that i've downloaded,
            // so i'll need another page
            print("*** time to load new data ***")
            await getData()
            
        }
        
    }
    
    func loadAll() async {
        guard urlString != "" else {return}
        await getData() // to get next page
        await loadAll() // keeps calling till the guard fails
    }
}
