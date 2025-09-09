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


let file = "/users/leomagtibay/documents/leo apps/json parser/tests/step2/valid.json"
//let file = "/users/leomagtibay/documents/leo apps/json parser/tests/step1/invalid.json"

var text = try String(contentsOfFile: file, encoding: .utf8)

if text.count == 0 {
    
    print("json is empty")
    
} else {
    // remove spaces before and after {}
    text = text.trimmingCharacters(in: .whitespacesAndNewlines)

    
    if text[text.startIndex] == "{" && text[text.index(before: text.endIndex)] == "}" {
        
        
        //print("{} is good")
        
        var keycheck: Int = 0
        
        for char in text {
            
            if char == "\"" {
                    keycheck += 1
                print("count: \(keycheck)")
            } else if char == ":" && keycheck > 1 {
                    print("0")
            }
            
        }
        
    } else {
        print("1") // fail
    }
    
}


// automate the damn testing
// put the logic above into a function
//

