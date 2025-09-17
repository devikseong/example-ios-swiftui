//
//  InitView.swift
//  
//
//  Created by FINGER on 9/17/25.
//

import SwiftUI
import UIKit
import Lottie

class InitViewModel: ObservableObject {
    @Published var text: String = "TEST"
}

struct InitView: View {
    
    let lottieView = LottieView(jsonName: "loding_icon")
    
    @ObservedObject var initViewModel = InitViewModel()
    
    var body: some View {
        
        ZStack() {
            ZStack() {
                HStack {
                    VStack() {
                        if !initViewModel.text.isEmpty {
                            Text(initViewModel.text).foregroundColor(Color.white)
        //                        .frame(maxWidth: .infinity ,alignment: .leading)
                            
                        }
                        
                        lottieView.frame(width: 100, height: 100)
                        
                    }
                    .background(Color.blue)
        //            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    
                }
                .frame(alignment: .top)
                .background(Color.green)
            }
            .frame(width: 200, height: 200)
            .background(Color.yellow)
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(Color.red)
        
    }
}

#Preview {
    InitView()
}
