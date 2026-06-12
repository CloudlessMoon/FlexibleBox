//
//  LayoutWeakProxy.swift
//  FlexibleBox
//
//  Created by jiasong on 2026/6/12.
//

import Foundation

final class LayoutWeakProxy {
    
    private(set) weak var layout: Layout?
    
    init(layout: Layout) {
        self.layout = layout
    }
    
}
