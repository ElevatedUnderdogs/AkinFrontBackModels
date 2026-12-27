//
//  File.swift
//
//
//  Created by Scott Lydon on 4/7/24.
//

import Foundation
import StrongContractClient

public typealias LoginRequest = Request<LoginPayload, LoginResponse>
extension LoginRequest {

    /// Purpose: Authenticates the user using their credentials (email and password, or other methods like OAuth).
    public static var login: Self {
        .init(method: .post, assertHasAccessToken: false)
    }
}
