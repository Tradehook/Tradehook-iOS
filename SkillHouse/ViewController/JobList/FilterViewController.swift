//
//  FilterViewController.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 08/10/24.
//

import UIKit

class FilterViewController: UIViewController {

    @IBOutlet weak var filterView: ContextualFilterView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }

    func setupUI () {
        self.filterView.dismiss = dismissView
        self.filterView.filterTapped = moveToFilterApplied
    }
    
    func moveToFilterApplied (isMap: Bool,skills: [FatchSettingSubInfo]) {
        dismissAllPresentedControllers {
            filterTypeHandlerAndPresent(isMap, skills)
        }
    }
}
