//
//  ColorsTableVC.swift
//  RandomColors
//
//  Created by rojin on 29.03.2026.
//

import UIKit

class ColorsTableVC: UIViewController {

    var colors :[UIColor] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        addColor()
        // Do any additional setup after loading the view.
    }
    func addColor(){
        for _ in 1..<50 {
            colors.append(.randomColor())
        }
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let destVC = segue.destination as! ColorDetailTableVC
        destVC.color = sender as? UIColor
    }
    enum ColorsTableInf  {
        static  let colorCell = "ColorCell"
        static  let toColorsDetailVC = "toColorsDetailVC"
    }

}

extension ColorsTableVC : UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return colors.count

    }

    // Delgete tüm verileri tekte çağırmayı değil viewde gözükenleri çaığrır kullanıcı diğe veriler için kaydırırsa veriler gelir

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard  let cell = tableView.dequeueReusableCell(withIdentifier:ColorsTableInf.colorCell) else{
            return UITableViewCell()
        }
        cell.backgroundColor = colors[indexPath.row]
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier:ColorsTableInf.toColorsDetailVC, sender: colors[indexPath.row])
    }
}
