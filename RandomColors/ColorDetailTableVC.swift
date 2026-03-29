//
//  ColorDetailTableVC.swift
//  RandomColors
//
//  Created by rojin on 29.03.2026.
//

import UIKit

class ColorDetailTableVC: UIViewController {
    var color:UIColor?
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = color ?? .blue

    }

}
