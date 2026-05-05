//
//  MyScanViewController.swift
//  PassportScanner
//
//  Original author: Edwin Vermeer (9/7/15)
//
//  © 2025 BITVION TECHNOLOGIES
//  All rights reserved.
//
//  Founder & Lead Developer: Akhil Shijo
//  📧 mrakhilshijo@gmail.com
//  📱 +91 8137864105
//  📍 Idukki, Kerala, India
//  🌐 https://akhilshijoinnov.site
//  💼 https://www.linkedin.com/in/akhil-shijo/
//  🐙 https://github.com/14akhilshijo
//

import Foundation

protocol ProcessMRZ {
    func processMRZ(mrz:MRZParser)
}

class MyScanViewController: PassportScannerController {
    
    /// Delegate set by the calling controler so that we can pass on ProcessMRZ events.
    var delegate: ProcessMRZ?
    
    // the .StartScan and .EndScan are IBOutlets and can be linked to your own buttons
    
    
    override func viewDidLoad() {
        super.viewDidLoad();
        self.debug = true // So that we can see what's going on (scan text and quality indicator)
        self.accuracy = 1  // 1 = all checksums should pass (is the default so we could skip this line)
        self.mrzType = .auto // Performs a little better when set to td1 or td3
        self.showPostProcessingFilters = true // Set this to true to to give you a good indication of the scan quality
    }
    
    
    /**
    For now just start scanning the moment this view is loaded
    */
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        self.StartScan(sender: self)
    }
    
    /**
    Called by the PassportScannerController when there was a succesfull scan
    
    :param: mrz The scanned MRZ
    */
    override func successfulScan(mrz: MRZParser) {
        print("mrz: {\(mrz.description)\n}")
        delegate?.processMRZ(mrz: mrz)
        self.dismiss(animated: true, completion: nil)
    }

    /**
    Called by the PassportScannerController when the 'close' button was pressed.
    */
    override func abortScan() {
        self.dismiss(animated: true, completion: nil)
    }

}
