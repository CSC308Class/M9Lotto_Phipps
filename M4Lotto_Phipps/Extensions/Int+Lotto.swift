//
//  Int+Lotto.swift
//  M4Lotto_Phipps
//
//  Created by Makendra Phipps on 3/31/26.
//

import Foundation

extension Int{
    
    static func uniqueRandomNumber(in range: ClosedRange<Int>, count: Int) -> [Int]{
        var nums = [Int]()
        while nums.count < count {
            let rndNum = Int.random(in: range)
            if !nums.contains(rndNum) {
                nums.append(rndNum)
            }
        }
        
        nums.sort()
        
        return nums
    }
    
}
