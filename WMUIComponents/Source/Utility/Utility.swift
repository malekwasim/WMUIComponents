//
//  Utility.swift
//  WMUIComponents
//
//  Created by Wasim on 09/11/22.
//

import Foundation

public class Utility {
    public static func bundle() -> Bundle? {
        #if SWIFT_PACKAGE
        return Bundle.module
        #else
        let frameworkBundle = Bundle(for: WMTextField.self)
        if let bundleURL = frameworkBundle.resourceURL?.appendingPathComponent("WMUIComponents.bundle"),
           let resourceBundle = Bundle(url: bundleURL) {
            return resourceBundle
        }
        return frameworkBundle
        #endif
    }

}
