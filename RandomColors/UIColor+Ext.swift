//
//  UIColor+Ext.swift
//  RandomColors
//
//  Created by rojin on 29.03.2026.
//

import UIKit

extension UIColor {
  static func randomColor() -> UIColor{
        let color :UIColor = UIColor( red: .random(in: 0...1),
                                      green: .random(in: 0...1),
                                      blue: .random(in: 0...1),
                                      alpha: 1)
        return color
    }
}
