//import UIKit
//
var selectedCeilingCategory = UserDefaults.standard.array(forKey: "CeilingCategory") as? [String] ?? []
var selectedHookCategory = UserDefaults.standard.array(forKey: "HookCategory") as? [String] ?? []
var selectedBindingCategory = UserDefaults.standard.array(forKey: "BindingCategory") as? [String] ?? []
var selectedUrgentCategory: [String] = UserDefaults.standard.array(forKey: "UrgentCategory") as? [String] ?? []
var height: Int = 0
var width: Int = 0
var Name: [String] = UserDefaults.standard.array(forKey: "Name") as? [String] ?? []
var Address: [String] = UserDefaults.standard.array(forKey: "Address") as? [String] ?? []
var Area: [String] = UserDefaults.standard.array(forKey: "Area") as? [String] ?? []
var PhoneNumer = UserDefaults.standard.array(forKey: "PhoneNumber") as? [String] ?? []
var Total_Area = UserDefaults.standard.array(forKey: "Total_Area") as? [Double] ?? []
var TotalPrice = UserDefaults.standard.array(forKey: "TotalPrice") as? [Double] ?? []
var StartDates = UserDefaults.standard.array(forKey: "StartDates") as? [Date] ?? []
func saveSelection() {

    UserDefaults.standard.set(Name, forKey: "Name")
    UserDefaults.standard.set(Address, forKey: "Address")
    UserDefaults.standard.set(PhoneNumer, forKey: "PhoneNumber")
    UserDefaults.standard.set(Area, forKey: "Area")
    UserDefaults.standard.set(Total_Area, forKey: "Total_Area")
    UserDefaults.standard.set(TotalPrice, forKey: "TotalPrice")
    UserDefaults.standard.set(selectedUrgentCategory, forKey: "UrgentCategory")
    UserDefaults.standard.set(selectedCeilingCategory, forKey: "CeilingCategory")
    UserDefaults.standard.set(selectedBindingCategory, forKey: "BindingCategory")
    UserDefaults.standard.set(selectedHookCategory, forKey: "HookCategory")
    UserDefaults.standard.set(StartDates, forKey: "StartDates")
}
//let txtS = UITextField()
//let StartDatePicker = UIDatePicker()
//
//class AddNew: UIViewController/*, UITextFieldDelegate*/ {
//    
//
//    var currentCeilingCategory: String? = nil
//    var currentHookCategory: String? = nil
//    var currentBindingCategory: String? = nil
//    var currentUrgentCategory: String? = nil
//    var currentName: String? = nil
//    var currentAddress: String? = nil
//    var currentPhoneNumber: String? = nil
//    var currentArea: String? = nil
//    var currentStDate: Date?
//    let calculatedVC = CalculatedResult()
//    var isUrgentWorkEnabled: Bool = false
//    var urgentWorkDropdown: UIButton!
//    
//    private let imageView = UIImageView()
//    let scrollView = UIScrollView()
//
//    lazy var checkBoxButton: UIButton = {
//        let button = UIButton(type: .custom)
//        button.setImage(UIImage(systemName: "square"), for: .normal)
//        button.setImage(UIImage(systemName: "checkmark.square.fill"), for: .selected)
//        button.tintColor = .AddButton
//        button.addTarget(self, action: #selector(toggleCheckbox), for: .touchUpInside)
//        return button
//    }()
//    
//    class MainContainerView: UIView {
//        func ViewContainer() -> UIView  {
//            let view  = UIView()
//            view.backgroundColorbackgroundColor = .mainTop
//            view.layer.masksToBounds = true
//            return view
//        }
//        
//        class AddProjectContainerView: UIView, UITextFieldDelegate {
//            weak var parentVC: AddNew?
//            
//                let CeilingiconImages: [UIImage?] = [
//                    UIImage(named: "Standard"),
//                    UIImage(named: "Vaulted"),
//                    UIImage(named: "Tray"),
//                    UIImage(named: "Aluminum"),
//                    UIImage(named: "Cathedral"),
//                    UIImage(named: "Beam")
//
//                ]
//                let HookiconImages: [UIImage?] = [
//                    UIImage(named: "C-Hook"),
//                    UIImage(named: "S-Hook"),
//                    UIImage(named: "Drop-Cieling-Hook"),
//                    UIImage(named: "Hooks"),
//                    UIImage(named: "Screw-in-Hook")
//                ]
//                let BindingImage: [UIImage?] = [
//                    UIImage(named: "Hay"),
//                    UIImage(named: "Wired")
//                ]
//            func SubViewContainer() -> UIView  {
//                let view  = UIView()
//                view.backgroundColor = .white
//                view.layer.cornerRadius = 30
//                view.layer.masksToBounds = true
//                return view
//            }
//            
//            func createDropdownButton(title: String, options: [String], selectionHandler: @escaping (String) -> Void) -> UIButton {
//                let button = UIButton(type: .system)
//                button.setTitle(title, for: .normal)
//                if #available(iOS 15.0, *) {
//                    var config = UIButton.Configuration.bordered()
//                    config.background.cornerRadius = 13
//                    config.titlePadding = 10
//                    config.imagePadding = 10
//                    config.baseBackgroundColor = .TextField
//                    config.baseForegroundColor = .white
//                    button.configuration = config
//                } else {
//                    button.titleEdgeInsets = UIEdgeInsets(top: 0, left: 150, bottom: 0, right: 10)
//                }
//                button.layer.cornerRadius = 10
//                button.setImage(UIImage(systemName: "chevron.down"), for: .normal)
//                button.configuration?.imagePlacement = .leading
//                button.configuration?.baseForegroundColor = .black
//                button.configuration?.imagePadding = 20
//                button.frame.size.height = 30
//                button.setTitleColor(UIColor.black, for: .normal)
//                button.titleLabel?.font = UIFont.systemFont(ofSize: 16,weight: .ultraLight)
//                button.contentHorizontalAlignment = .left
//                
//                var menuItems: [UIAction] = []
//                for (index, option) in options.enumerated() {
//                    let iconImage = CeilingiconImages.count > index ? CeilingiconImages[index] : nil
//                    let action = UIAction(title: option, image: iconImage, handler: { _ in
//                        button.setTitle(option, for: .normal)
//                        selectionHandler(option)
//                    })
//                    menuItems.append(action)
//                }
//                button.menu = UIMenu(title: "Select", children: menuItems)
//                button.showsMenuAsPrimaryAction = true
//                return button
//            }
//            
//            func HookDropdownButton(title: String, options: [String], selectionHandler: @escaping (String) -> Void) -> UIButton {
//                let button = UIButton(type: .system)
//                button.setTitle(title, for: .normal)
//                if #available(iOS 15.0, *) {
//                    var config = UIButton.Configuration.bordered()
//                    config.background.cornerRadius = 13
//                    config.titlePadding = 10
//                    config.imagePadding = 10
//                    config.baseBackgroundColor = .TextField
//                    config.baseForegroundColor = .white
//                    button.configuration = config
//                } else {
//                    button.titleEdgeInsets = UIEdgeInsets(top: 0, left: 150, bottom: 0, right: 10)
//                }
//                button.layer.cornerRadius = 10
//                button.setImage(UIImage(systemName: "chevron.down"), for: .normal)
//                button.configuration?.imagePlacement = .leading
//                button.configuration?.baseForegroundColor = .black
//                button.configuration?.imagePadding = 20
//                button.frame.size.height = 30
//                button.setTitleColor(UIColor.black, for: .normal)
//                button.titleLabel?.font = UIFont.systemFont(ofSize: 16,weight: .ultraLight)
//                button.contentHorizontalAlignment = .left
//                
//                var menuItems: [UIAction] = []
//                for (index, option) in options.enumerated() {
//                    let iconImage = HookiconImages.count > index ? HookiconImages[index] : nil
//                    let action = UIAction(title: option, image: iconImage, handler: { _ in
//                        button.setTitle(option, for: .normal)
//                        selectionHandler(option)
//                    })
//                    menuItems.append(action)
//                }
//                button.menu = UIMenu(title: "Select", children: menuItems)
//                button.showsMenuAsPrimaryAction = true
//                return button
//            }
//            func BindingDropdownButton(title: String, options: [String], selectionHandler: @escaping (String) -> Void) -> UIButton {
//                let button = UIButton(type: .system)
//                button.setTitle(title, for: .normal)
//                if #available(iOS 15.0, *) {
//                    var config = UIButton.Configuration.bordered()
//                    config.background.cornerRadius = 13
//                    config.titlePadding = 10
//                    config.imagePadding = 10
//                    config.baseBackgroundColor = .TextField
//                    config.baseForegroundColor = .white
//                    button.configuration = config
//                } else {
//                    button.titleEdgeInsets = UIEdgeInsets(top: 0, left: 150, bottom: 0, right: 10)
//                }
//                button.backgroundColor = .TextField
//                button.layer.cornerRadius = 10
//                button.setImage(UIImage(systemName: "chevron.down"), for: .normal)
//                button.configuration?.imagePlacement = .leading
//                button.configuration?.baseForegroundColor = .black
//                button.configuration?.imagePadding = 20
//                button.frame.size.height = 30
//                button.setTitleColor(UIColor.black, for: .normal)
//                button.titleLabel?.font = UIFont.systemFont(ofSize: 16,weight: .ultraLight)
//                button.contentHorizontalAlignment = .left
//
//                var menuItems: [UIAction] = []
//                for (index, option) in options.enumerated() {
//                    let iconImage = BindingImage.count > index ? BindingImage[index] : nil
//                    let action = UIAction(title: option, image: iconImage, handler: { _ in
//                        button.setTitle(option, for: .normal)
//                        selectionHandler(option)
//                    })
//                    menuItems.append(action)
//                }
//                button.menu = UIMenu(title: "Select", children: menuItems)
//                button.showsMenuAsPrimaryAction = true
//                return button
//            }
//        
//            func UrgentWorkDropdownButton(title: String, options: [String], selectionHandler: @escaping (String) -> Void) -> UIButton {
//                let button = UIButton(type: .system)
//                button.setTitle(title, for: .normal)
//                if #available(iOS 15.0, *) {
//                    var config = UIButton.Configuration.bordered()
//                    config.background.cornerRadius = 13
//                    config.titlePadding = 10
//                    config.imagePadding = 10
//                    config.baseBackgroundColor = .TextField
//                    config.baseForegroundColor = .white
//                    button.configuration = config
//                } else {
//                    button.titleEdgeInsets = UIEdgeInsets(top: 0, left: 150, bottom: 0, right: 10)
//                }
//                button.layer.cornerRadius = 10
//                button.setImage(UIImage(systemName: "chevron.down"), for: .normal)
//                button.configuration?.imagePlacement = .leading
//                button.configuration?.baseForegroundColor = .black
//                button.configuration?.imagePadding = 20
//                button.frame.size.height = 30
//                button.setTitleColor(UIColor.black, for: .normal)
//                button.titleLabel?.font = UIFont.systemFont(ofSize: 16,weight: .ultraLight)
//                button.contentHorizontalAlignment = .left
//                
//                var menuItems: [UIAction] = []
//                for (_, option) in options.enumerated() {
////                    let iconImage = HookiconImages.count > index ? HookiconImages[index] : nil
//                    let action = UIAction(title: option, handler: { _ in
//                        button.setTitle(option, for: .normal)
//                        selectionHandler(option)
//                    })
//                    menuItems.append(action)
//                }
//                button.menu = UIMenu(title: "Select", children: menuItems)
//                button.showsMenuAsPrimaryAction = true
//                return button
//            }
//            
//             func Start_Date() -> UITextField {
//                 txtS.placeholder = "Select a Date"
//                 txtS.textColor = .black
//                 txtS.backgroundColor = .TextField
//                 txtS.layer.cornerRadius = 15
//                 txtS.font = UIFont.systemFont(ofSize: 16)
//                 txtS.textAlignment = .left
//                 txtS.isUserInteractionEnabled = true
//
//                 let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 220, height: 50))
//                 let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
//                 label.text = "Start Date"
//                 label.textColor = .darkGray
//                 label.font = UIFont.systemFont(ofSize: 16, weight: .bold)
//                 containerView.addSubview(label)
//                 txtS.leftView = containerView
//                 txtS.leftViewMode = .always
//
//                 return txtS
//             }
//            
//            func WidthTextField() -> UITextField {
//                let txt = UITextField()
//                txt.placeholder = "Enter Width in ft "
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.frame.size.height = 50
//                txt.keyboardType = .decimalPad
//                txt.delegate = self
//                let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: txt.frame.height))
//                txt.leftView = paddingView
//                txt.leftViewMode = .always
//                txt.addTarget(self, action: #selector((widthTextFieldDidEndEditing)), for: .editingChanged)
//                return txt
//            }
//            
//            @objc private func widthTextFieldDidEndEditing(_ textField: UITextField) {
//                if let text = textField.text, let value = Int(text) {
//                    width = value
//                } else {
//                    width = 0
//                }
//            }
//            
//            func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
//                if textField.placeholder?.contains("width") == true {
//                    let allowedCharacters = CharacterSet.decimalDigits
//                    let characterSet = CharacterSet(charactersIn: string)
//                    return allowedCharacters.isSuperset(of: characterSet) || string == "."
//                }
//                return true
//            }
//            
//            func HeightTextField() -> UITextField {
//                let txt = UITextField()
//                txt.placeholder = "Enter Height in ft"
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.frame.size.height = 50
//                txt.keyboardType = .decimalPad
//                txt.delegate = self
//                let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: txt.frame.height))
//                txt.leftView = paddingView
//                txt.leftViewMode = .always
//                txt.addTarget(self, action: #selector((HtextFieldDidEndEditing)), for: .editingChanged)
//                return txt
//            }
//            
//            @objc private func HtextFieldDidEndEditing(_ textField: UITextField) {
//                if let text = textField.text, let value = Int(text) {
//                    height = value
//                } else {
//                    height = 0
//                }
//            }
//            func NameTextField() -> UITextField {
//                let txt = UITextField()
//                txt.placeholder = "Enter Full Name"
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.frame.size.height = 50
//                txt.keyboardType = .default
//                txt.autocapitalizationType = .words
//                txt.delegate = self
//                txt.autocorrectionType = .no
//                let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: txt.frame.height))
//                txt.leftView = paddingView
//                txt.leftViewMode = .always
//                txt.addTarget(self, action: #selector(nameTextFieldDidEndEditing(_:)), for: .editingDidEnd)
//                return txt
//            }
//
//            @objc private func nameTextFieldDidEndEditing(_ textField: UITextField) {
//                guard let text = textField.text?.trimmingCharacters(in: .whitespacesAndNewlines), !text.isEmpty else {
//                    parentVC?.currentName = nil
//                    return
//                }
//                parentVC?.currentName = text
//                print("Name set to:", text)  // Debug print
//            }
//            
//            func AddressTextField() -> UITextField {
//                let txt = UITextField()
//                txt.placeholder = "Enter Your Complete Address"
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.frame.size.height = 50
//                txt.keyboardType = .default
//                txt.autocapitalizationType = .words
//                txt.delegate = self
//                txt.autocorrectionType = .no
//                let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: txt.frame.height))
//                txt.leftView = paddingView
//                txt.leftViewMode = .always
//                txt.addTarget(self, action: #selector(addressTextFieldDidEndEditing(_:)), for: .editingDidEnd)
//                return txt
//            }
//            
//            @objc func addressTextFieldDidEndEditing(_ textField: UITextField) {
//                parentVC?.currentAddress = textField.text?.trimmingCharacters(in: .whitespacesAndNewlines)
//                print("Address set to:", parentVC?.currentAddress ?? "nil")
//            }
//            
//            func NumberTextField() -> UITextField {
//                let txt = UITextField()
//                txt.placeholder = "Enter Your Phone Number"
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.frame.size.height = 50
//                txt.keyboardType = .decimalPad
//                txt.delegate = self
//                let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: txt.frame.height))
//                txt.leftView = paddingView
//                txt.leftViewMode = .always
//                txt.addTarget(self, action: #selector(phoneTextFieldDidEndEditing(_:)), for: .editingDidEnd)
//                return txt
//            }
//            
//            @objc private func phoneTextFieldDidEndEditing(_ textField: UITextField) {
//                let text = textField.text?.trimmingCharacters(in: .whitespacesAndNewlines)
//                parentVC?.currentPhoneNumber = text?.isEmpty ?? true ? nil : text
//                print("Phone set to:", parentVC?.currentPhoneNumber ?? "nil")
//            }
//
//            func AreaTextField() -> UITextField {
//                let txt = UITextField()
//                txt.placeholder = "Enter Your Area"
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.frame.size.height = 50
//                txt.keyboardType = .default
//                txt.delegate = self
//                let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: txt.frame.height))
//                txt.leftView = paddingView
//                txt.leftViewMode = .always
//                txt.addTarget(self, action: #selector(areaTextFieldDidEndEditing(_:)), for: .editingDidEnd)
//                return txt
//            }
//            
//            @objc private func areaTextFieldDidEndEditing(_ textField: UITextField) {
//                let text = textField.text?.trimmingCharacters(in: .whitespacesAndNewlines)
//                parentVC?.currentArea = text?.isEmpty ?? true ? nil : text
//                print("Area set to:", parentVC?.currentArea ?? "nil")
//            }
//            
//            func Heading(ProjectName: String) -> UIView {
//                let containerView = UIView()
//                containerView.layer.cornerRadius = 15
//                containerView.backgroundColor = .white
//                containerView.translatesAutoresizingMaskIntoConstraints = false
//                let headtext = UILabel()
//                headtext.text = " \(ProjectName)"
//                headtext.textColor = .black
//                headtext.font = UIFont.systemFont(ofSize: 20, weight: .bold)
//                headtext.textAlignment = .center
//                headtext.translatesAutoresizingMaskIntoConstraints = false
//                containerView.addSubview(headtext)
//                
//                UIKit.NSLayoutConstraint.activate([
//                    headtext.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
//                    headtext.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
//                    containerView.heightAnchor.constraint(equalToConstant: 50),
//                    containerView.widthAnchor.constraint(equalToConstant: 200)
//                ])
//                return containerView
//            }
//            func Submit() -> UIButton {
//                let button = UIButton(type: .system)
//                button.setTitle("Submit", for: .normal)
//                button.setTitleColor(.white, for: .normal)
//                button.backgroundColor = .AddButton
//                button.layer.cornerRadius = 18
//                button.titleLabel?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
//                button.translatesAutoresizingMaskIntoConstraints = false
//                return button
//            }
//            func Cancel() -> UIButton {
//                let button = UIButton(type: .system)
//                button.setTitle("Cancel", for: .normal)
//                button.setTitleColor(.white, for: .normal)
//                button.backgroundColor = .AddButton
//                button.layer.cornerRadius = 18
//                button.titleLabel?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
//                button.translatesAutoresizingMaskIntoConstraints = false
//                return button
//            }
//        }
//    }
//    
//    func ResetValue(){
//        selectedHookCategory.removeAll()
//        selectedBindingCategory.removeAll()
//        selectedCeilingCategory.removeAll()
//        Total_Area.removeAll()
//        TotalPrice.removeAll()
//        StartDates.removeAll()
//        PhoneNumer.removeAll()
//        Area.removeAll()
//        Address.removeAll()
//        Name.removeAll()
//        saveSelection()
//    }
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        
////        ResetValue()
//        
//        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap))
//        view.addGestureRecognizer(tapGesture)
//
//        view.backgroundColor = .white
//
//        // Logo setup
//        let logoImageView = UIImageView()
//        logoImageView.image = UIImage(named: "Logo")
//        logoImageView.contentMode = .scaleAspectFit
//        logoImageView.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(logoImageView)
//
//        // Main container setup
//        let MainClass = MainContainerView()
//        MainClass.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(MainClass)
//
//        // Scroll view setup
//        scrollView.translatesAutoresizingMaskIntoConstraints = false
//        scrollView.alwaysBounceVertical = true
//        view.addSubview(scrollView)
//
//        // Content view for scroll view
//        let contentView = UIView()
//        contentView.translatesAutoresizingMaskIntoConstraints = false
//        scrollView.addSubview(contentView)
//
//        let Class = MainContainerView.AddProjectContainerView()
//        Class.parentVC = self
//        Class.translatesAutoresizingMaskIntoConstraints = false
//        contentView.addSubview(Class)
//
//        let View = MainClass.ViewContainer()
//        contentView.addSubview(View)
//        View.translatesAutoresizingMaskIntoConstraints = false
//
//        let SubView = Class.SubViewContainer()
//        contentView.addSubview(SubView)
//        SubView.translatesAutoresizingMaskIntoConstraints = false
//
//        // Constraints for scroll view and content view
//        NSLayoutConstraint.activate([
//            // Logo constraints
//            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -20),
//            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            logoImageView.widthAnchor.constraint(equalToConstant: 100),
//            logoImageView.heightAnchor.constraint(equalToConstant: 100),
//
//            // Scroll view constraints
//            scrollView.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: -10),
//            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
//
//            // Content view constraints
//            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
//            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
//            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
//            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
//            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
//
//            // Other views
//            View.leftAnchor.constraint(equalTo: contentView.leftAnchor),
//            View.rightAnchor.constraint(equalTo: contentView.rightAnchor),
//            View.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: 50),
//            View.heightAnchor.constraint(equalToConstant: 1500),
//
//            SubView.leftAnchor.constraint(equalTo: contentView.leftAnchor, constant: 16.5),
//            SubView.rightAnchor.constraint(equalTo: contentView.rightAnchor, constant: -16.5),
//            SubView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 80),
//            SubView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
////            SubView.heightAnchor.constraint(equalToConstant: 100)
//        ])
//
//        // Form elements
//        let dropDown = Class.createDropdownButton(title: "Select Ceiling Category", options: ["Standard", "Vaulted", "Tray", "Aluminum", "Cathedral", "Beam"]) { selectedOption in
//            self.currentCeilingCategory = selectedOption
//        }
//        contentView.addSubview(dropDown)
//        dropDown.frame = CGRect(x: 36, y: 180, width: 330, height: 60)
//
//        let HookdropDown = Class.HookDropdownButton(title: "Select Hook-Type", options: ["C-Hooks", "S-Hooks", "Drop-Ceiling", "Hooks", "Screw-in-Hooks"]) { selectedOption in
//            self.currentHookCategory = selectedOption
//        }
//        contentView.addSubview(HookdropDown)
//        HookdropDown.frame = CGRect(x: 36, y: 257, width: 330, height: 60)
//
//        let BindingdropDown = Class.BindingDropdownButton(title: "Select Binding-Type", options: ["Hay", "Copper-Wire"]) { selectedOption in
//            self.currentBindingCategory = selectedOption
//        }
//        contentView.addSubview(BindingdropDown)
//        BindingdropDown.frame = CGRect(x: 36, y: 335, width: 330, height: 60)
//
//        // Urgent work checkbox and label
//        let urgentLabel = UILabel()
//        urgentLabel.text = "Urgent Work"
//        urgentLabel.textColor = .black
//        urgentLabel.font = UIFont.systemFont(ofSize: 16)
//
//        checkBoxButton.translatesAutoresizingMaskIntoConstraints = false
//        urgentLabel.translatesAutoresizingMaskIntoConstraints = false
//
//        let urgentStack = UIStackView(arrangedSubviews: [checkBoxButton, urgentLabel])
//        urgentStack.axis = .horizontal
//        urgentStack.spacing = 10
//        urgentStack.alignment = .center
//        urgentStack.translatesAutoresizingMaskIntoConstraints = false
//        contentView.addSubview(urgentStack)
//
//        NSLayoutConstraint.activate([
//            urgentStack.topAnchor.constraint(equalTo: BindingdropDown.bottomAnchor, constant: 10),
//            urgentStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 36),
//            checkBoxButton.widthAnchor.constraint(equalToConstant: 25),
//            checkBoxButton.heightAnchor.constraint(equalToConstant: 25)
//        ])
//        urgentWorkDropdown = Class.UrgentWorkDropdownButton(title: "Select Urgent-Category", options: ["3 Days (+20%)", "5 Days (+15%)", "7 Days (+10%)"]) { selectedOption in
//            self.currentUrgentCategory = selectedOption
////            selectedUrgentCategory.append(selectedOption)
//            selectedUrgentCategory = [selectedOption]
//            UserDefaults.standard.set(selectedUrgentCategory, forKey: "UrgentCategory")
//        }
////        urgentWorkDropdown = Class.UrgentWorkDropdownButton(title: "Select Urgent-Category", options: ["3 Days (+20%)", "5 Days (+15%)", "7 Days (+10%)"]) { selectedOption in
////            self.currentUrgentCategory = selectedOption
////        }
//        urgentWorkDropdown.isEnabled = false
//        urgentWorkDropdown.alpha = 0.5
//        contentView.addSubview(urgentWorkDropdown)
//        urgentWorkDropdown.frame = CGRect(x: 36, y: 440, width: 330, height: 60)
//
//        // Date picker setup
//        StartDatePicker.datePickerMode = .date
//        StartDatePicker.preferredDatePickerStyle = .inline
//        StartDatePicker.addTarget(self, action: #selector(dateChanged(_:)), for: .valueChanged)
//        txtS.inputView = StartDatePicker
//        txtS.delegate = self
//
//        let formatter = DateFormatter()
//        formatter.dateFormat = "dd-MM-yyyy"
//        formatter.dateStyle = .medium
//        txtS.text = formatter.string(from: Date())
//        calculatedVC.StDate = Date()
//
//        // Add other form fields
//        let NameTextField = Class.NameTextField()
//        NameTextField.frame = CGRect(x: 36, y: 100, width: 330, height: 60)
//        contentView.addSubview(NameTextField)
//
//        let dateTextField = Class.Start_Date()
//        dateTextField.frame = CGRect(x: 36, y: 520, width: 330, height: 60)
//        contentView.addSubview(dateTextField)
//        
//        let addressTextField = Class.AddressTextField()
//        addressTextField.frame = CGRect(x: 36, y: 760, width: 330, height: 60)
//        contentView.addSubview(addressTextField)
//
//        let widthTextField = Class.WidthTextField()
//        widthTextField.delegate = self
//        widthTextField.frame = CGRect(x: 36, y: 600, width: 330, height: 60)
//        contentView.addSubview(widthTextField)
//
//        let heightTextField = Class.HeightTextField()
//        heightTextField.delegate = self
//        heightTextField.frame = CGRect(x: 36, y: 680, width: 330, height: 60)
//        contentView.addSubview(heightTextField)
//        
//        let AreaTextField = Class.AreaTextField()
//        AreaTextField.frame = CGRect(x: 36, y: 840, width: 330, height: 60)
//        contentView.addSubview(AreaTextField)
//        
//        let PhNumTextField = Class.NumberTextField()
//        PhNumTextField.frame = CGRect(x: 36, y: 920, width: 330, height: 60)
//        contentView.addSubview(PhNumTextField)
//
//        let pageName = Class.Heading(ProjectName: "Add Ceiling Details")
//        contentView.addSubview(pageName)
//        NSLayoutConstraint.activate([
//            pageName.centerXAnchor.constraint(equalTo: contentView.centerXAnchor, constant: -85),
//            pageName.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20)
//        ])
//
//        let Submitbutton = Class.Submit()
//        contentView.addSubview(Submitbutton)
//        NSLayoutConstraint.activate([
//            Submitbutton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor, constant: -100),
//            Submitbutton.widthAnchor.constraint(equalToConstant: 130),
//            Submitbutton.heightAnchor.constraint(equalToConstant: 55),
//            Submitbutton.topAnchor.constraint(equalTo: AreaTextField.bottomAnchor, constant: 110),
//            Submitbutton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -50),
//        ])
//
//        let Cancelbutton = Class.Cancel()
//        contentView.addSubview(Cancelbutton)
//        NSLayoutConstraint.activate([
//            Cancelbutton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor, constant: 100),
//            Cancelbutton.widthAnchor.constraint(equalToConstant: 130),
//            Cancelbutton.heightAnchor.constraint(equalToConstant: 55),
//            Cancelbutton.topAnchor.constraint(equalTo: AreaTextField.bottomAnchor, constant: 110),
//            Cancelbutton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -50),
//        ])
//
//        Submitbutton.addTarget(self, action: #selector(Calculation), for: .touchUpInside)
//        Cancelbutton.addTarget(self, action: #selector(Home), for: .touchUpInside)
//    }
//    
//    @objc func handleTap(){
//        self.view.endEditing(true)
//    }
//    
//    @objc func Calculation() {
//        view.endEditing(true)
//        
//        guard let ceiling = currentCeilingCategory,
//              let hook = currentHookCategory,
//              let binding = currentBindingCategory,
//              let name = currentName, !name.isEmpty,
//              let address = currentAddress, !address.isEmpty,
//              let phoneNumber = currentPhoneNumber, !phoneNumber.isEmpty,
//              let area = currentArea, !area.isEmpty,
//              width > 0,
//              height > 0 else {
//                    print("💥 Validation Failed")
//                    print("ceiling: \(String(describing: currentCeilingCategory))")
//                    print("hook: \(String(describing: currentHookCategory))")
//                    print("binding: \(String(describing: currentBindingCategory))")
//                    print("name: \(String(describing: currentName))")
//                    print("address: \(String(describing: currentAddress))")
//                    print("phoneNumber: \(String(describing: currentPhoneNumber))")
//                    print("area: \(String(describing: currentArea))")
//                    print("width: \(width), height: \(height)")
//            showAlert(message: "Please fill in all required fields before submitting.")
//            return
//        }
//        
//        if isUrgentWorkEnabled && currentUrgentCategory == nil {
//            showAlert(message: "Please select an urgent work category.")
//            return
//        }
//        
//        if !isUrgentWorkEnabled {
//            selectedUrgentCategory.append("None")
//            UserDefaults.standard.set(selectedUrgentCategory, forKey: "UrgentCategory")
//        }
//        
//        calculatedVC.ceiling1 = ceiling
//        calculatedVC.binding1 = binding
//        calculatedVC.hook1 = hook
//        calculatedVC.name1 = name
//        calculatedVC.address1 = address
//        calculatedVC.area1 = area
//        calculatedVC.PNumber1 = phoneNumber
//        calculatedVC.StDate = currentStDate ?? Date()
//        calculatedVC.width = width
//        calculatedVC.height = height
//        
//        calculatedVC.modalPresentationStyle = .fullScreen
//        self.present(calculatedVC, animated: false, completion: nil)
//    }
//    
//    func showAlert(message: String){
//        let alert = UIAlertController(title: "Missing Information", message: message, preferredStyle: .alert)
//        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
//        present(alert, animated: false, completion: nil)
//    }
//    
//    @objc func toggleCheckbox() {
//        checkBoxButton.isSelected = !checkBoxButton.isSelected
//        isUrgentWorkEnabled = checkBoxButton.isSelected
//        urgentWorkDropdown.isEnabled = isUrgentWorkEnabled
//        urgentWorkDropdown.alpha = isUrgentWorkEnabled ? 1.0 : 0.5
//    }
//    
//    @objc private func dismissVC() {
//        dismiss(animated: true)
//    }
//    
//    @objc private func handleDoubleTap(_ recognizer: UITapGestureRecognizer) {
//        if scrollView.zoomScale == 1 {
//            scrollView.setZoomScale(3, animated: true)
//        } else {
//            scrollView.setZoomScale(1, animated: true)
//        }
//    }
//    
//    @objc func Home() {
//        let alertController = UIAlertController(title: "Discard Project", message: "Are You sure you want to Exit?", preferredStyle: .alert)
//        let yesAction = UIAlertAction(title: "Yes", style: .destructive) { _ in
//            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
//               let window = windowScene.windows.first {
//                let Hnav = HomePage()
//                window.rootViewController = Hnav
//                UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: {}, completion: nil)
//            }
//        }
//        let noAction = UIAlertAction(title: "No", style: .cancel, handler: nil)
//        alertController.addAction(yesAction)
//        alertController.addAction(noAction)
//        
//        present(alertController, animated: true)
//    }
////    @objc func Home() {
////        let alertController = UIAlertController(title: "Discard Project", message: "Are You sure you want to Exit?", preferredStyle: .alert)
////        let yesAction = UIAlertAction(title: "Yes", style: .destructive){ _ in
////            let Hnav = HomePage()
////            Hnav.modalPresentationStyle = .fullScreen
////            self.present(Hnav, animated: false, completion: nil)
////        }
////        let noAction = UIAlertAction(title: "No", style: .cancel, handler: nil)
////        alertController.addAction(yesAction)
////        alertController.addAction(noAction)
////        
////        present(alertController, animated: false)
////    }
//    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
//       let allowedCharacters = CharacterSet.decimalDigits
//       let characterSet = CharacterSet(charactersIn: string)
//       return allowedCharacters.isSuperset(of: characterSet)
//   }
//    @objc func dateChanged(_ sender: UIDatePicker) {
////        DatePicker.isHidden = false
//        let selectedDate = sender.date
//        calculatedVC.StDate = selectedDate
//        print(selectedDate)
//        let formatter = DateFormatter()
//        formatter.dateFormat = "dd-MM-yyyy"
//        formatter.dateStyle = .medium
//        txtS.text = formatter.string(from: sender.date)
//        view.endEditing(true)
//    }
//}
//extension AddNew: UITextFieldDelegate {
//    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
//        if textField == txtS && textField.text?.isEmpty == true {
//            txtS.placeholder = "Select Date"
//        }
//        return true;
//    }
//}
//
//extension AddNew: UIScrollViewDelegate {
//    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
//        return imageView
//    }
//}
//
//#Preview{
//    AddNew()
//}
////all ui elements size should increase in ipad including font size, button size , image size , app name size , and tagline font size compatible both for iphone and ipad for following code

import UIKit

// MARK: - Models & Persistence

//struct ProjectOrder: Codable {
//    let planName: String?
//    let price: String?
//    let customerName: String
//    let phoneNumber: String
//    let address: String
//    let area: String
//    let selectedRooms: String?
//    let ceilingType: String
//    let hookType: String
//    let bindingType: String
//    let isUrgent: Bool
//    let height: Int
//    let width: Int
//    let totalArea: Double
//    let totalPrice: Double
//    let orderDate: Date
//    var status: String // "Pending", "Completed", ...
//}
//
//final class DataStore {
//    static let shared = DataStore()
//    private let ordersKey = "SavedOrders_v2"
//    private init() {}
//
//    func save(order: Order) {
//        var existing = loadOrders()
//        existing.append(order)
//        saveOrders(existing)
//    }
//
//    func loadOrders() -> [Order] {
//        guard let data = UserDefaults.standard.data(forKey: ordersKey) else { return [] }
//        let decoder = JSONDecoder()
//        if let arr = try? decoder.decode([Order].self, from: data) {
//            return arr
//        }
//        return []
//    }
//
//    func saveOrders(_ orders: [Order]) {
//        let encoder = JSONEncoder()
//        if let d = try? encoder.encode(orders) {
//            UserDefaults.standard.set(d, forKey: ordersKey)
//        }
//    }
//}

// MARK: - AddNew ViewController (Refactored & Responsive)

class AddNew: UIViewController {

    // MARK: - Public / Related VCs
    private let calculatedVC = CalculatedResult() // your existing VC, used at the end

    // MARK: - Data sources
    private let ceilingOptions = ["Standard", "Vaulted", "Tray", "Aluminum", "Cathedral", "Beam"]
    private let hookOptions = ["C-Hooks", "S-Hooks", "Drop-Ceiling", "Hooks", "Screw-in-Hooks"]
    private let bindingOptions = ["Hay", "Copper-Wire"]
    private let urgentOptions = ["3 Days (+20%)", "5 Days (+15%)", "7 Days (+10%)"]

    // MARK: - UI Elements
    private let scrollView = UIScrollView()
    private let stack = UIStackView()

    private let logoImageView: UIImageView = {
        let iv = UIImageView(image: UIImage(named: "Logo"))
        iv.contentMode = .scaleAspectFit
        iv.setContentHuggingPriority(.defaultHigh, for: .vertical)
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    // Fields
    private lazy var nameField = self.makeTextField(placeholder: "Enter Full Name")
    private lazy var addressField = self.makeTextField(placeholder: "Enter Your Complete Address")
    private lazy var phoneField = self.makeTextField(placeholder: "Enter Your Phone Number", keyboard: .phonePad)
    private lazy var areaField = self.makeTextField(placeholder: "Enter Your Area")

    private lazy var widthField = self.makeTextField(placeholder: "Enter Width (ft)", keyboard: .numberPad)
    private lazy var heightField = self.makeTextField(placeholder: "Enter Height (ft)", keyboard: .numberPad)

    // Dropdown Buttons (use UIMenu)
    private lazy var ceilingButton = self.makeDropdownButton(title: "Select Ceiling Type", options: ceilingOptions, icons: self.ceilingIconNames)
    private lazy var hookButton = self.makeDropdownButton(title: "Select Hook Type", options: hookOptions, icons: self.hookIconNames)
    private lazy var bindingButton = self.makeDropdownButton(title: "Select Binding Type", options: bindingOptions, icons: self.bindingIconNames)

    // Urgent
    private let urgentSwitch: UISwitch = {
        let sw = UISwitch()
        sw.onTintColor = UIColor.systemRed
        sw.translatesAutoresizingMaskIntoConstraints = false
        return sw
    }()
    private let urgentLabel: UILabel = {
        let l = UILabel()
        l.text = "Urgent Work"
        l.font = UIFont.preferredFont(forTextStyle: .body)
        l.adjustsFontForContentSizeCategory = true
        return l
    }()
    private lazy var urgentDropdownButton = self.makeDropdownButton(title: "Select Urgent Category", options: urgentOptions, icons: nil)

    // Date
    private let dateTextField: UITextField = {
        let t = UITextField()
        t.placeholder = "Start Date"
        t.backgroundColor = .TextField
        t.layer.cornerRadius = 10
        t.translatesAutoresizingMaskIntoConstraints = false
        t.heightAnchor.constraint(equalToConstant: 55).isActive = true
        t.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        t.leftViewMode = .always
        t.font = UIFont.preferredFont(forTextStyle: .body)
        t.adjustsFontForContentSizeCategory = true
        return t
    }()
    private let datePicker = UIDatePicker()

    // Submit / Cancel
    private let submitButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("Submit", for: .normal)
        b.backgroundColor = UIColor.systemGreen
        b.setTitleColor(.white, for: .normal)
        b.layer.cornerRadius = 14
        b.titleLabel?.font = UIFont.preferredFont(forTextStyle: .headline)
        b.translatesAutoresizingMaskIntoConstraints = false
        b.heightAnchor.constraint(equalToConstant: 56).isActive = true
        return b
    }()
    private let cancelButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("Cancel", for: .normal)
        b.backgroundColor = UIColor.systemGray
        b.setTitleColor(.white, for: .normal)
        b.layer.cornerRadius = 14
        b.titleLabel?.font = UIFont.preferredFont(forTextStyle: .headline)
        b.translatesAutoresizingMaskIntoConstraints = false
        b.heightAnchor.constraint(equalToConstant: 56).isActive = true
        return b
    }()

    // MARK: - Internal state (replaces globals)
    private var selectedCeiling: String?
    private var selectedHook: String?
    private var selectedBinding: String?
    private var selectedUrgentCategory: String? // nil if none selected
    private var selectedDate: Date = Date()

    // Icon names (optional - your asset names)
    private var ceilingIconNames: [String]? {
        ["Standard","Vaulted","Tray","Aluminum","Cathedral","Beam"]
    }
    private var hookIconNames: [String]? {
        ["C-Hook","S-Hook","Drop-Cieling-Hook","Hooks","Screw-in-Hook"]
    }
    private var bindingIconNames: [String]? {
        ["Hay","Wired"]
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .mainTop
        setupScrollStack()
        setupDatePicker()
        setupActions()
        applyAdaptiveSizing()
        registerKeyboardNotifications()
        fillDefaultsIfAny()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        // adapt logo size a bit depending on available space
        adjustLogoSize()
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        applyAdaptiveSizing()
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    // MARK: - Setup UI

    private func setupScrollStack() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        stack.axis = .vertical
        stack.alignment = .fill
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -20),
            stack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor, constant: -40)
        ])

        // Build form: logo, heading, fields, dropdowns, date, urgent, buttons
        stack.addArrangedSubview(logoImageView)
        // logo height constraint adjusted in adjustLogoSize()

        // Heading
        let heading = makeHeadingLabel("Add Ceiling Details")
        stack.addArrangedSubview(heading)

        // Name, Address, Phone, Area
        [nameField, addressField, phoneField, areaField].forEach { stack.addArrangedSubview($0) }

        // Width & Height horizontal stack
        let dimsStack = UIStackView(arrangedSubviews: [widthField, heightField])
        dimsStack.axis = .horizontal
        dimsStack.spacing = 12
        dimsStack.distribution = .fillEqually
        dimsStack.translatesAutoresizingMaskIntoConstraints = false
        stack.addArrangedSubview(dimsStack)

        // Dropdowns
        stack.addArrangedSubview(ceilingButton)
        stack.addArrangedSubview(hookButton)
        stack.addArrangedSubview(bindingButton)

        // Urgent row: switch + label + dropdown (dropdown disabled until switch on)
        let urgentRow = UIStackView()
        urgentRow.axis = .horizontal
        urgentRow.spacing = 12
        urgentRow.alignment = .center
        urgentRow.translatesAutoresizingMaskIntoConstraints = false

        urgentRow.addArrangedSubview(urgentLabel)
        urgentRow.addArrangedSubview(urgentSwitch)
        // add spacer
        let spacer = UIView()
        spacer.setContentHuggingPriority(.defaultLow, for: .horizontal)
        urgentRow.addArrangedSubview(spacer)
        urgentRow.addArrangedSubview(urgentDropdownButton)
        stack.addArrangedSubview(urgentRow)

        // Date field
        stack.addArrangedSubview(dateTextField)

        // Buttons row
        let buttonsRow = UIStackView(arrangedSubviews: [submitButton, cancelButton])
        buttonsRow.axis = .horizontal
        buttonsRow.spacing = 12
        buttonsRow.distribution = .fillEqually
        buttonsRow.translatesAutoresizingMaskIntoConstraints = false
        stack.addArrangedSubview(buttonsRow)
    }

    private func makeHeadingLabel(_ text: String) -> UILabel {
        let l = UILabel()
        l.text = text
        l.font = UIFont.preferredFont(forTextStyle: .title2)
        l.adjustsFontForContentSizeCategory = true
        l.textAlignment = .center
        l.numberOfLines = 0
        return l
    }

    // MARK: - UI Helpers

    private func makeTextField(placeholder: String, keyboard: UIKeyboardType = .default) -> UITextField {
        let t = UITextField()
        t.placeholder = placeholder
        t.backgroundColor = .secondarySystemBackground
        t.layer.cornerRadius = 10
        t.font = UIFont.preferredFont(forTextStyle: .body)
        t.adjustsFontForContentSizeCategory = true
        t.keyboardType = keyboard
        t.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        t.leftViewMode = .always
        t.translatesAutoresizingMaskIntoConstraints = false
        t.heightAnchor.constraint(equalToConstant: 55).isActive = true
        t.delegate = self
        return t
    }

    private func makeDropdownButton(title: String, options: [String], icons: [String]?) -> UIButton {
        let btn = UIButton(type: .system)
        btn.setTitle(title, for: .normal)
        btn.setTitleColor(.label, for: .normal)
        btn.contentHorizontalAlignment = .left
        btn.titleLabel?.font = UIFont.preferredFont(forTextStyle: .body)
        btn.backgroundColor = .secondarySystemBackground
        btn.layer.cornerRadius = 10
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.heightAnchor.constraint(equalToConstant: 55).isActive = true

        // build UIMenu when tapped
        var actions: [UIAction] = []
        for (index, option) in options.enumerated() {
            let image: UIImage? = {
                guard let icons = icons, icons.indices.contains(index) else { return nil }
                return UIImage(named: icons[index])
            }()
            let action = UIAction(title: option, image: image) { [weak self] act in
                btn.setTitle(option, for: .normal)
                // set corresponding variable
                self?.dropdownSelected(option: option, forButton: btn)
            }
            actions.append(action)
        }
        let menu = UIMenu(title: "", children: actions)
        btn.menu = menu
        btn.showsMenuAsPrimaryAction = true
        return btn
    }

    private func dropdownSelected(option: String, forButton: UIButton) {
        // Identify button and assign to internal state
        switch forButton {
        case ceilingButton:
            selectedCeiling = option
        case hookButton:
            selectedHook = option
        case bindingButton:
            selectedBinding = option
        case urgentDropdownButton:
            selectedUrgentCategory = option
        default:
            break
        }
    }

    // MARK: - Date Picker

    private func setupDatePicker() {
        if #available(iOS 13.4, *) {
            datePicker.preferredDatePickerStyle = .wheels
        }
        datePicker.datePickerMode = .date
        dateTextField.inputView = datePicker
        let tool = UIToolbar()
        tool.sizeToFit()
        let done = UIBarButtonItem(barButtonSystemItem: .done, target: self, action: #selector(dateDoneTapped))
        tool.setItems([UIBarButtonItem.flexibleSpace(), done], animated: false)
        dateTextField.inputAccessoryView = tool
        datePicker.addTarget(self, action: #selector(dateValueChanged(_:)), for: .valueChanged)
        updateDateText(date: Date())
    }

    @objc private func dateDoneTapped() {
        selectedDate = datePicker.date
        updateDateText(date: selectedDate)
        view.endEditing(true)
    }

    @objc private func dateValueChanged(_ sender: UIDatePicker) {
        updateDateText(date: sender.date)
    }

    private func updateDateText(date: Date) {
        let f = DateFormatter()
        f.dateStyle = .medium
        dateTextField.text = f.string(from: date)
        selectedDate = date
    }

    // MARK: - Actions & Keyboard

    private func setupActions() {
        submitButton.addTarget(self, action: #selector(didTapSubmit), for: .touchUpInside)
        cancelButton.addTarget(self, action: #selector(didTapCancel), for: .touchUpInside)
        urgentSwitch.addTarget(self, action: #selector(urgentSwitchChanged(_:)), for: .valueChanged)
        // initially urgent dropdown disabled
        urgentDropdownButton.isEnabled = false
        urgentDropdownButton.alpha = 0.6
    }

    @objc private func urgentSwitchChanged(_ sender: UISwitch) {
        urgentDropdownButton.isEnabled = sender.isOn
        urgentDropdownButton.alpha = sender.isOn ? 1.0 : 0.6
        if !sender.isOn {
            selectedUrgentCategory = nil
            urgentDropdownButton.setTitle("Select Urgent Category", for: .normal)
        }
    }

    @objc private func didTapCancel() {
        // confirm discard
        let ac = UIAlertController(title: "Discard Project", message: "Are you sure you want to exit?", preferredStyle: .alert)
        ac.addAction(UIAlertAction(title: "Yes", style: .destructive, handler: { _ in
            // navigate back to HomePage if available, otherwise dismiss
            if let nav = self.navigationController {
                if nav.viewControllers.first is HomePage {
                    nav.popToRootViewController(animated: true)
                } else {
                    self.dismiss(animated: true)
                }
            } else {
                self.dismiss(animated: true)
            }
        }))
        ac.addAction(UIAlertAction(title: "No", style: .cancel))
        present(ac, animated: true)
    }

    @objc private func didTapSubmit() {
        view.endEditing(true)

        // Validate
        guard let name = nameField.text?.trimmingCharacters(in: .whitespacesAndNewlines), !name.isEmpty,
              let address = addressField.text?.trimmingCharacters(in: .whitespacesAndNewlines), !address.isEmpty,
              let phone = phoneField.text?.trimmingCharacters(in: .whitespacesAndNewlines), !phone.isEmpty,
              let area = areaField.text?.trimmingCharacters(in: .whitespacesAndNewlines), !area.isEmpty,
              let ceiling = selectedCeiling,
              let hook = selectedHook,
              let binding = selectedBinding else {
            showAlert(title: "Missing Information", message: "Please fill all required fields and pick ceiling/hook/binding.")
            return
        }

        guard let widthText = widthField.text, let w = Int(widthText),
              let heightText = heightField.text, let h = Int(heightText),
              w > 0, h > 0 else {
            showAlert(title: "Invalid Dimensions", message: "Please enter valid width and height (numbers greater than zero).")
            return
        }

        // Calculation logic from original code:
        let totalArea = Double(w * h)
        // Price calculation — original used messy stripping from a price label. Here, as none provided, use a base price per sq ft heuristic
        // You can adapt to your pricing logic. I'll use Rs. 80 per sq.ft as example base.
        let basePricePerSqFt: Double = 80
        var totalPrice = basePricePerSqFt * totalArea
        if urgentSwitch.isOn, let urgent = selectedUrgentCategory {
            // apply urgency multiplier from string (e.g. "+20%")
            if let percent = Self.extractPercent(from: urgent) {
                totalPrice *= (1 + percent)
            }
        }
        // Also keep simple arrays (backwards compatibility) if you need them
        appendLegacyStorage(name: name, address: address, phone: phone, area: area, areaValue: totalArea, priceValue: totalPrice, startDate: selectedDate, ceiling: ceiling, hook: hook, binding: binding, urgency: selectedUrgentCategory ?? "None")

        // Pass data into CalculatedResult (if your VC expects properties)
        // adapted from your original usage:
        calculatedVC.ceiling1 = ceiling
        calculatedVC.binding1 = binding
        calculatedVC.hook1 = hook
        calculatedVC.name1 = name
        calculatedVC.address1 = address
        calculatedVC.area1 = area
        calculatedVC.PNumber1 = phone
        calculatedVC.StDate = selectedDate
        calculatedVC.width = w
        calculatedVC.height = h
        print(calculatedVC.name1)
        print(calculatedVC.binding1)
        calculatedVC.modalPresentationStyle = .fullScreen
        self.present(calculatedVC, animated: true)
    }

    // backward compatibility arrays (keeps functionality similar to your old globals)
    private func appendLegacyStorage(name: String, address: String, phone: String, area: String, areaValue: Double, priceValue: Double, startDate: Date, ceiling: String, hook: String, binding: String, urgency: String) {
        var nameArr = UserDefaults.standard.array(forKey: "Name") as? [String] ?? []
        nameArr.append(name)
        UserDefaults.standard.set(nameArr, forKey: "Name")

        var addressArr = UserDefaults.standard.array(forKey: "Address") as? [String] ?? []
        addressArr.append(address)
        UserDefaults.standard.set(addressArr, forKey: "Address")

        var phoneArr = UserDefaults.standard.array(forKey: "PhoneNumber") as? [String] ?? []
        phoneArr.append(phone)
        UserDefaults.standard.set(phoneArr, forKey: "PhoneNumber")

        var areaArr = UserDefaults.standard.array(forKey: "Area") as? [String] ?? []
        areaArr.append(area)
        UserDefaults.standard.set(areaArr, forKey: "Area")

        var totalAreaArr = UserDefaults.standard.array(forKey: "Total_Area") as? [Double] ?? []
        totalAreaArr.append(areaValue)
        UserDefaults.standard.set(totalAreaArr, forKey: "Total_Area")

        var totalPriceArr = UserDefaults.standard.array(forKey: "TotalPrice") as? [Double] ?? []
        totalPriceArr.append(priceValue)
        UserDefaults.standard.set(totalPriceArr, forKey: "TotalPrice")

        var dateArr = UserDefaults.standard.array(forKey: "StartDates") as? [Date] ?? []
        dateArr.append(startDate)
        UserDefaults.standard.set(dateArr, forKey: "StartDates")

        var ceilingArr = UserDefaults.standard.array(forKey: "CeilingCategory") as? [String] ?? []
        ceilingArr.append(ceiling)
        UserDefaults.standard.set(ceilingArr, forKey: "CeilingCategory")

        var hookArr = UserDefaults.standard.array(forKey: "HookCategory") as? [String] ?? []
        hookArr.append(hook)
        UserDefaults.standard.set(hookArr, forKey: "HookCategory")

        var bindingArr = UserDefaults.standard.array(forKey: "BindingCategory") as? [String] ?? []
        bindingArr.append(binding)
        UserDefaults.standard.set(bindingArr, forKey: "BindingCategory")

        var urgentArr = UserDefaults.standard.array(forKey: "UrgentCategory") as? [String] ?? []
        urgentArr.append(urgency)
        UserDefaults.standard.set(urgentArr, forKey: "UrgentCategory")
    }

    private static func extractPercent(from string: String) -> Double? {
        // find pattern like "+20%" or "20%"
        let digits = string.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
        if let val = Double(digits) {
            return val / 100.0
        }
        return nil
    }

    // MARK: - Adaptive Sizing (iPad / Regular Size)
    private func applyAdaptiveSizing() {
        let isPad = traitCollection.userInterfaceIdiom == .pad ||
            traitCollection.horizontalSizeClass == .regular

        // Increase heights and font sizes on iPad
        let fieldHeight: CGFloat = isPad ? 70 : 65
        [nameField, addressField, phoneField, areaField, widthField, heightField, ceilingButton, hookButton, bindingButton, urgentDropdownButton, dateTextField].forEach { view in
            if let v = view as? UITextField {
                // remove old height constraints and add new
                v.constraints.filter { $0.firstAttribute == .height }.forEach { $0.constant = fieldHeight }
            } else if let v = view as? UIButton {
                v.constraints.filter { $0.firstAttribute == .height }.forEach { $0.constant = fieldHeight }
            }
        }

        // Logo
        adjustLogoSize()

        // Buttons
        submitButton.titleLabel?.font = UIFont.preferredFont(forTextStyle: isPad ? .title2 : .headline)
        cancelButton.titleLabel?.font = UIFont.preferredFont(forTextStyle: isPad ? .title2 : .headline)
    }

    private func adjustLogoSize() {
        let isPad = traitCollection.userInterfaceIdiom == .pad || traitCollection.horizontalSizeClass == .regular
        let logoHeight: CGFloat = isPad ? 180 : 100

        // Remove previous explicit heights (if any)
        logoImageView.constraints.filter { $0.firstAttribute == .height }.forEach { $0.isActive = false }
        logoImageView.heightAnchor.constraint(equalToConstant: logoHeight).isActive = true
    }

    // MARK: - Keyboard adjustments

    private func registerKeyboardNotifications() {
        NotificationCenter.default.addObserver(self, selector: #selector(kbWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(kbWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }

    @objc private func kbWillShow(_ n: Notification) {
        guard let userInfo = n.userInfo,
              let kbFrame = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        let kbHeight = kbFrame.height
        scrollView.contentInset.bottom = kbHeight + 16
    }

    @objc private func kbWillHide(_ n: Notification) {
        scrollView.contentInset.bottom = 0
    }

    // MARK: - Utilities

    private func showAlert(title: String, message: String) {
        let ac = UIAlertController(title: title, message: message, preferredStyle: .alert)
        ac.addAction(UIAlertAction(title: "OK", style: .default))
        present(ac, animated: true)
    }

    private func fillDefaultsIfAny() {
        // prefill date and any previously stored values if you want
        updateDateText(date: Date())
    }
}

// MARK: - UITextFieldDelegate
extension AddNew: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // Only allow numbers for width/height
        if textField == widthField || textField == heightField {
            let allowed = CharacterSet.decimalDigits
            let set = CharacterSet(charactersIn: string)
            return allowed.isSuperset(of: set)
        }
        return true
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        // basic return behavior to move to next
        if textField == nameField { addressField.becomeFirstResponder() }
        else if textField == addressField { phoneField.becomeFirstResponder() }
        else if textField == phoneField { areaField.becomeFirstResponder() }
        else { textField.resignFirstResponder() }
        return true
    }
}
