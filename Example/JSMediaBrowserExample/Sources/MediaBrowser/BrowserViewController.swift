//
//  BrowserViewController.swift
//  JSMediaBrowserExample
//
//  Created by jiasong on 2023/1/5.
//  Copyright © 2023 jiasong. All rights reserved.
//

import UIKit
import JSMediaBrowser
import JSMediaBrowserBusinessForSDWebImage
import JSMediaBrowserBusinessForSDWebImagePhotos
import SnapKit
import SDWebImage
import JSMediaBrowserMediaView
import JSMediaBrowserMediaZoomView
import JSMediaBrowserBusiness

class BrowserViewController: MediaBrowserViewController {
    
    private var isNotchedScreen: Bool {
        return UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
            .contains { $0.safeAreaInsets.bottom > 0 }
    }
    
    private lazy var shareControl: ShareControl = {
        return ShareControl()
    }()
    
    private lazy var pageControl: PageControl = {
        return PageControl()
    }()
    
    init() {
        super.init()
        
        self.eventHandler = MediaBrowserViewControllerEventHandlerProvider(
            didChangedData: { [weak self] _, _ in
                guard let self = self else { return }
                self.updatePageControl()
            },
            willDisplayPhotoCell: { [weak self] in
                guard let self = self else { return }
                self.willDisplayPhotoCell($0, at: $1)
            },
            willScrollHalf: { [weak self] in
                guard let self = self else { return }
                self.updatePageControl(for: $1)
            },
            didLongPress: { [weak self] _, _ in
                guard let self = self else { return }
                self.setCurrentPage(Int.random(in: 0..<self.dataSource.count), animated: true)
            }
        )
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.addSubview(self.shareControl)
        self.shareControl.snp.makeConstraints { (make) in
            make.right.equalTo(self.view.snp.right).offset(-20)
            make.bottom.equalTo(self.view.safeAreaLayoutGuide.snp.bottom).offset(self.isNotchedScreen ? 0 : -20)
            make.height.equalTo(30)
        }
        self.view.addSubview(self.pageControl)
        self.pageControl.snp.makeConstraints { (make) in
            make.width.equalTo(self.view.snp.width).multipliedBy(0.5)
            make.centerX.equalTo(self.view.snp.centerX)
            make.bottom.equalTo(self.view.safeAreaLayoutGuide.snp.bottom).offset(self.isNotchedScreen ? 0 : -20)
            make.height.equalTo(30)
        }
        
        self.shareControl.onSave = { [weak self] in
            guard let self = self else { return }
            if let item = self.dataSource[self.currentPage] as? ImageItem {
                SDWebImageManager.shared.loadImage(
                    with: item.source.url,
                    options: [.retryFailed],
                    context: [
                        .queryCacheType: SDImageCacheType.disk.rawValue
                    ],
                    progress: nil
                ) { _, data, _, _, _, _ in
                    guard let data = data else {
                        return
                    }
                    PHPhotoLibrary.shared().performChanges {
                        PHAssetCreationRequest.forAsset().addResource(with: .photo, data: data, options: nil)
                    } completionHandler: { success, error in
                        DispatchQueue.main.async {
                            let message = success ? "保存成功" : (error?.localizedDescription ?? "")
                            let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
                            self.present(alert, animated: true)
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                                alert.dismiss(animated: true)
                            }
                        }
                    }
                }
            }
            
        }
        self.pageControl.onValueChanged = { [weak self] in
            guard let self = self else { return }
            self.setCurrentPage($0, animated: true)
        }
        
        self.addTransition(
            prepare: { [weak self] in
                guard let self = self else { return }
                if $0.type.isAppear && !$0.isCancelled {
                    self.shareControl.alpha = 0.0
                    self.pageControl.alpha = self.shareControl.alpha
                }
            },
            animating: { [weak self] in
                guard let self = self else { return }
                if $0.isInteractive {
                    self.shareControl.alpha = $0.type.isAppear ? $0.percentComplete : 1 - $0.percentComplete
                } else {
                    self.shareControl.alpha = $0.type.isAppear ? 1.0 : 0.0
                }
                self.pageControl.alpha = self.shareControl.alpha
            },
            completion: { _ in }
        )
    }
    
    override func forceEnableInteractivePopGestureRecognizer() -> Bool {
        return true
    }
    
}

extension BrowserViewController {
    
    private func updatePageControl(for index: Int? = nil) {
        self.pageControl.numberOfPages = self.totalUnitPage
        self.pageControl.currentPage = index ?? self.currentPage
    }
    
    private func willDisplayPhotoCell(_ cell: PhotoCell, at index: Int) {
        
    }
    
}
