//
//  Layout.swift
//  FlexibleBox
//
//  Created by jiasong on 2023/6/20.
//

import UIKit
import yoga

@MainActor public final class Layout {
    
    public typealias MeasureSize = (CGSize) -> CGSize
    
    private static let yogaConfig: YGConfigRef = {
        guard let config = YGConfigNew() else {
            fatalError()
        }
        YGConfigSetExperimentalFeatureEnabled(config, .webFlexBasis, true)
        YGConfigSetErrata(config, .all);
        /// 设置为0，不参与yoga内部的像素对齐，否则可能会有奇怪的UI问题
        YGConfigSetPointScaleFactor(config, 0)
        return config
    }()
    
    private let yogaNode: YGNodeRef
    private let measureSize: MeasureSize
    private var weakProxy: LayoutWeakProxy!
    
    public init(measureSize: @escaping MeasureSize) {
        self.measureSize = measureSize
        self.yogaNode = YGNodeNewWithConfig(Layout.yogaConfig)
        self.weakProxy = LayoutWeakProxy(layout: self)
        
        YGNodeSetContext(self.yogaNode, Unmanaged.passUnretained(self.weakProxy).toOpaque())
        YGNodeSetMeasureFunc(self.yogaNode, Layout.yogaMeasureSize)
    }
    
    deinit {
        YGNodeFree(self.yogaNode)
    }
    
}

extension Layout {
    
    private typealias YogaMeasureSize = @convention(c) (YGNodeConstRef?, Float, YGMeasureMode, Float, YGMeasureMode) -> YGSize
    
    private static let yogaMeasureSize: YogaMeasureSize = {
        return { node, width, widthMode, height, heightMode in
            
            return .init(width: 0, height: 0)
        }
    }()
    
}
