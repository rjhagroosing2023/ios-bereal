//
//  Comment.swift
//  lab-insta-parse
//
//  Created by Rudra Jhagroosingh on 10/15/24.
//

import Foundation
import ParseSwift

struct Comment: ParseObject {
    var objectId: String?
    var createdAt: Date?
    var updatedAt: Date?
    var ACL: ParseACL?
    var originalData: Data?

    // Custom properties for comments
    var content: String
    var user: User?  // The user who made the comment
    
    init() {
            content = ""
            user = nil
        }
}
