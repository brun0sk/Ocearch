//
//  Image.swift
//  Ocearch
//
//  Created by Turma01-23 on 26/06/25.
//

import Foundation

struct FishImage: Codable, Hashable {
    let _id: String
    let _rev: String
    let fishName: String?
    let imageUrl: String?
}
