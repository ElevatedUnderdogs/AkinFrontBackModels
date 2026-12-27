//
//  NearbyUser.swift
//  akin
//
//  Created by Scott Lydon on 8/4/19.
//  Copyright © 2019 ElevatedUnderdogs. All rights reserved.
//

import Foundation

extension String {

    var imageIDFromString: String {
        if contains("/"), let imageID = components(separatedBy: "/").last {
            return imageID
        }
        return self
    }
}
