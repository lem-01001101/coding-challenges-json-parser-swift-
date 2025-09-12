//
//  main.swift
//  json parser
//
//  Created by Leo Magtibay on 9/2/25.
//

import Foundation

/*
    1. read file
    2. iterate per character
    3. lexer - while reading per character we create tokens
    4. parsers - we identify each tokens and check if "grammar" is good
 */

/*
 step 1-2
 0. check if empty
 1. check for brackets
 2. check if key has ""
 3. check if there is comma and if there is another element after the comma
 
 then automate testing by putting logic into a function then iterate through the test folder
 
 notes: separator is ": " for each element, separator for each element is ",\n"
 */

/*
 step 3
 4. check if value is boolean, string, numeric, or null
 */


func checkJSON(file: String) -> Bool {
    
    if file.count == 0 { // empty json file
        return false
    } else {
        var text = file.trimmingCharacters(in: .whitespacesAndNewlines) // remove whitespace and newlines before or after {}
        
        if text[text.startIndex] == "{" && text[text.index(before: text.endIndex)] == "}" {
            
            /*
              here we check the validity of key and value
             1. have a 2d array
             2. separate by commas
             3. each element within the array will have two values, key and value
             [ [key, value] , [key, value] , [key, value] , [key, value] ]
             
             check if any of the key has ""
             check if values are either bool, string, int, null, etc
             */
            
            
            // remove brackets
            text.remove(at: text.startIndex)
            text.remove(at: text.index(before: text.endIndex))
            text = text.trimmingCharacters(in: .whitespacesAndNewlines) // clean up whitespace and newlines again for good measure
            
            if text.hasSuffix(",") { // if we have a trailing comma, then fail by JSON Parsing standards
                return false
            }
            
            //establish array
            var keyvaluePairs: [[String]] = []
            
            // seperate each keyvalue pair then seperate key and value
            keyvaluePairs = text.split(separator: ",").map { String($0).split(separator: ":").map(String.init) }

            
            // trim key and value
            keyvaluePairs = keyvaluePairs.map { row in
                row.map { $0.trimmingCharacters(in: .whitespacesAndNewlines)}
            }
            
            // check keys if valid
            for element in keyvaluePairs {
                if !element[0].hasPrefix("\"") || !element[0].hasSuffix("\"") {
                    return false
                }
            }
            
            return true
            // check if values are valid
            
        } else {
            print("invalid brackets")
            return false
        }
        
    }
 
    //return false
}



let fileManager = FileManager.default

guard let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first else {
    fatalError("Could not find Documents directory")
}

let tests = documentsURL.appendingPathComponent("Leo Apps/json parser/tests/step2")

do {
    let items = try fileManager.contentsOfDirectory(at: tests, includingPropertiesForKeys: nil)
    for item in items {
        //print("Found: \(item.lastPathComponent)")
        //print("Found: \(item)")
        let text = try String(contentsOf: item, encoding: .utf8)
        if checkJSON(file: text) {
            print("test for \(item.lastPathComponent): 0 - valid")
        } else {
            print("test for \(item.lastPathComponent): 1 - invalid ")
        }
    }
} catch {
    print("Error reading directory: \(error)")
}



