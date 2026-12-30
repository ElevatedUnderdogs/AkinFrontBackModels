//
//  PhysicalQRUpdateMaterialRequestContract.swift
//  AkinFrontBackModels
//

import Foundation
import StrongContractClient

public typealias PhysicalQRUpdateMaterialRequestContract = Request<
    PhysicalQRUpdateMaterialRequest,
    PhysicalQRMutationResponse
>
extension PhysicalQRUpdateMaterialRequestContract {

    /// Changes a placed code's material without moving it: an admin, or the person who assigned it.
    public static var physicalQRUpdateMaterial: Self {
        .init(method: .post)
    }
}
