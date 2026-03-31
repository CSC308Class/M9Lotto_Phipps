//
//  ViewController.swift
//  M4Lotto_Phipps
//
//  Created by Makendra Phipps on 2/10/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var numLabel1: UILabel!
    
    @IBOutlet weak var numLabel2: UILabel!
    
    @IBOutlet weak var numLabel3: UILabel!
    
    @IBOutlet weak var numLabel4: UILabel!
    
    @IBOutlet weak var numLabel5: UILabel!
    
    @IBOutlet weak var numLabel6: UILabel!
    
    @IBOutlet weak var numLabel7: UILabel!
    
    
    
    @IBOutlet var labels: [UILabel]!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        
        let rand1 = Int.random(in: 1...45)
        
        numLabel1.text =
        "\(rand1)"
        
        switch rand1{
        case 1...10:
            numLabel1.backgroundColor = .red
            numLabel1.textColor = .white
        case 11...20:
            numLabel1.backgroundColor = .green
            numLabel1.textColor = .black
        case 21...30:
            numLabel1.backgroundColor = .blue
            numLabel1.textColor = .white
        case 31...40:
            numLabel1.backgroundColor = .yellow
            numLabel1.textColor = .black
        case 41...45:
            numLabel1.backgroundColor = .purple
            numLabel1.textColor = .black
        default:
            break
        }
        
        let rand2 = Int.random(in: 1...45)
        
        numLabel2.text =
        "\(rand2)"
        
        switch rand2{
        case 1...10:
            numLabel2.backgroundColor = .red
            numLabel2.textColor = .white
        case 11...20:
            numLabel2.backgroundColor = .green
            numLabel2.textColor = .black
        case 21...30:
            numLabel2.backgroundColor = .blue
            numLabel2.textColor = .white
        case 31...40:
            numLabel2.backgroundColor = .yellow
            numLabel2.textColor = .black
        case 41...45:
            numLabel2.backgroundColor = .purple
            numLabel2.textColor = .black
        default:
            break
        }
        
        let rand3 = Int.random(in: 1...45)
        
        numLabel3.text =
        "\(rand3)"
        
        switch rand3{
        case 1...10:
            numLabel3.backgroundColor = .red
            numLabel3.textColor = .white
        case 11...20:
            numLabel3.backgroundColor = .green
            numLabel3.textColor = .black
        case 21...30:
            numLabel3.backgroundColor = .blue
            numLabel3.textColor = .white
        case 31...40:
            numLabel3.backgroundColor = .yellow
            numLabel3.textColor = .black
        case 41...45:
            numLabel3.backgroundColor = .purple
            numLabel3.textColor = .black
        default:
            break
        }
        
        
        let rand4 = Int.random(in: 1...45)
        
        numLabel4.text =
        "\(rand4)"
        
        switch rand4{
        case 1...10:
            numLabel4.backgroundColor = .red
            numLabel4.textColor = .white
        case 11...20:
            numLabel4.backgroundColor = .green
            numLabel4.textColor = .black
        case 21...30:
            numLabel4.backgroundColor = .blue
            numLabel4.textColor = .white
        case 31...40:
            numLabel4.backgroundColor = .yellow
            numLabel4.textColor = .black
        case 41...45:
            numLabel4.backgroundColor = .purple
            numLabel4.textColor = .black
        default:
            break
        }
        
        let rand5 = Int.random(in: 1...45)
        
        numLabel5.text =
        "\(rand5)"
        
        switch rand5{
        case 1...10:
            numLabel5.backgroundColor = .red
            numLabel5.textColor = .white
        case 11...20:
            numLabel5.backgroundColor = .green
            numLabel5.textColor = .black
        case 21...30:
            numLabel5.backgroundColor = .blue
            numLabel5.textColor = .white
        case 31...40:
            numLabel5.backgroundColor = .yellow
            numLabel5.textColor = .black
        case 41...45:
            numLabel5.backgroundColor = .purple
            numLabel5.textColor = .black
        default:
            break
        }
        
        let rand6 = Int.random(in: 1...45)
        
        numLabel6.text =
        "\(rand6)"
        
        switch rand6{
        case 1...10:
            numLabel6.backgroundColor = .red
            numLabel6.textColor = .white
        case 11...20:
            numLabel6.backgroundColor = .green
            numLabel6.textColor = .black
        case 21...30:
            numLabel6.backgroundColor = .blue
            numLabel6.textColor = .white
        case 31...40:
            numLabel6.backgroundColor = .yellow
            numLabel6.textColor = .black
        case 41...45:
            numLabel6.backgroundColor = .purple
            numLabel6.textColor = .black
        default:
            break
        }
        
        let rand7 = Int.random(in: 1...45)
        
        numLabel7.text =
        "\(rand7)"
        
        numLabel7.backgroundColor = .orange
        numLabel7.textColor = .white
    }
    
    func getColors(from number: Int?) -> (backgroundColor: UIColor, textColor: UIColor){
        guard let number else{
            return (UIColor.orange, UIColor.white)
        }
        
        switch number {
        case 1...10:
            return(UIColor.red, UIColor.white)
        case 11...20:
            return(UIColor.green, UIColor.black)
        case 21...30:
            return(UIColor.blue, UIColor.white)
        case 31...40:
            return(UIColor.yellow, UIColor.black)
        case 41...45:
            return(UIColor.purple, UIColor.black)
        default:
            return (UIColor.orange, UIColor.white)
        }
        
    }
    
    override func viewWillTransition(to size: CGSize, with coordinator: any UIViewControllerTransitionCoordinator) {
        coordinator.animate { _ in
            for label in self.labels{
                label.layer.cornerRadius = label.bounds.width / 2
                
                label.clipsToBounds = true
                
                
            }
        }

    }
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        
        let nums = Int.uniqueRandomNumber(in: 1...45, count: labels.count)
        
        for (index, label) in labels.enumerated(){
            if label == labels.last{
                label.setLottoNumber(nums[index], with: .orange, textColor: .white)
            }else{
                label.setLottoNumber(nums[index])
            }
            
        }
        
        
       
    }
    


}





