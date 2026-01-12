//import UIKit
//
//class CalculatedResult: UIViewController {
//    
//    var ceiling1: String = ""
//    var hook1: String = ""
//    var binding1: String = ""
//    var name1: String = ""
//    var address1: String = ""
//    var area1: String = ""
//    var PNumber1: String = ""
//    var width: Int = 0
//    var height: Int = 0 
//    var Total_Price: Double = 0
//    var StDate: Date = Date()
//    var isUrgent: Bool = false
//    var urgentPlan: String = ""
//    
//    let scrollView: UIScrollView = {
//        let sv = UIScrollView()
//        sv.translatesAutoresizingMaskIntoConstraints = false
//        sv.alwaysBounceVertical = true
//        return sv
//    }()
//    
//    let contentView: UIView = {
//        let view = UIView()
//        view.translatesAutoresizingMaskIntoConstraints = false
//        return view
//    }()
//    
//    class MainContainerView: UIView {
//        func ViewContainer() -> UIView  {
//            let view  = UIView()
//            view.backgroundColor = .mainTop
//            view.layer.masksToBounds = true
//            return view
//        }        
//        class AddProjectContainerView: UIView {
//            func SubViewContainer() -> UIView  {
//                let view  = UIView()
//                view.backgroundColor = .white
//                view.layer.cornerRadius = 30
//                view.layer.masksToBounds = true
//                return view
//            }
//            func Price_SQF(Price: Int) -> UITextField {
//                let txt = UITextField()
//                txt.text = "\(Price) Rs."
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.font = UIFont.systemFont(ofSize: 16)
//                txt.textAlignment = .left
//                txt.isUserInteractionEnabled = false
//                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
//                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
//                label.text = "Per Square ft. Price"
//                label.textColor = .darkGray
//                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
//                containerView.addSubview(label)
//                txt.leftView = containerView
//                txt.leftViewMode = .always
//                return txt
//            }
//            func Area(Area: Double) -> UITextField {
//                let txt = UITextField()
//                txt.text = "\(Area) ft²"
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.font = UIFont.systemFont(ofSize: 16)
//                txt.textAlignment = .left
//                txt.isUserInteractionEnabled = false // Make it non-editable
//                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
//                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
//                label.text = "Total Area"
//                label.textColor = .darkGray
//                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
//                containerView.addSubview(label)
//                txt.leftView = containerView
//                txt.leftViewMode = .always
//                return txt
//            }
//            func Quoted_Price(Initial_Price: Double) -> UITextField {
//                let txt = UITextField()
//                txt.text = "\(Initial_Price) Rs."
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.font = UIFont.systemFont(ofSize: 16)
//                txt.textAlignment = .left
//                txt.isUserInteractionEnabled = false
//                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
//                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
//                label.text = "Initial Price"
//                label.textColor = .darkGray
//                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
//                containerView.addSubview(label)
//                txt.leftView = containerView
//                txt.leftViewMode = .always
//
//                return txt
//            }
//            func Discount(Discount_Price: Double) -> UITextField {
//                let txt = UITextField()
//                txt.text = "\(Discount_Price) Rs."
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.font = UIFont.systemFont(ofSize: 16)
//                txt.textAlignment = .left
//                txt.isUserInteractionEnabled = false
//                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
//                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
//                label.text = "10% Discount"
//                label.textColor = .darkGray
//                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
//                containerView.addSubview(label)
//                txt.leftView = containerView
//                txt.leftViewMode = .always
//                return txt
//            }
//            func Total_Price(Total_Price: Double) -> UITextField {
//                let txt = UITextField()
//                txt.text = "\(Total_Price) Rs."
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.font = UIFont.systemFont(ofSize: 16)
//                txt.textAlignment = .left
//                txt.isUserInteractionEnabled = false
//                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
//                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
//                label.text = "Total Price"
//                label.textColor = .darkGray
//                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
//                containerView.addSubview(label)
//                txt.leftView = containerView
//                txt.leftViewMode = .always
//
//                return txt
//            }            
//            func StartDate(SDate: Date) -> UITextField {
//                let txt = UITextField()
//                txt.text = "\(SDate)"
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 10
//                txt.font = UIFont.systemFont(ofSize: 16)
//                txt.textAlignment = .left
//                txt.isUserInteractionEnabled = false
//                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 230, height: 50))
//                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
//                label.text = "Start Date"
//                label.textColor = .darkGray
//                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
//                containerView.addSubview(label)
//                txt.leftView = containerView
//                txt.leftViewMode = .always
//                return txt
//            }
//            func Advance_Payment(Advance: Double) -> UITextField {
//                let txt = UITextField()
//                txt.text = "\(Advance) Rs."
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.font = UIFont.systemFont(ofSize: 16)
//                txt.textAlignment = .left
//                txt.isUserInteractionEnabled = false
//                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
//                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
//                label.text = "Advance 50% is"
//                label.textColor = .darkGray
//                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
//                containerView.addSubview(label)
//                txt.leftView = containerView
//                txt.leftViewMode = .always
//
//                return txt
//            }
//            func Balance_Amount(Balance_Amount: Double) -> UITextField {
//                let txt = UITextField()
//                txt.text = "\(Balance_Amount) Rs."
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.font = UIFont.systemFont(ofSize: 16)
//                txt.textAlignment = .left
//                txt.isUserInteractionEnabled = false
//                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
//                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
//                label.text = "Balance"
//                label.textColor = .darkGray
//                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
//                containerView.addSubview(label)
//                txt.leftView = containerView
//                txt.leftViewMode = .always
//
//                return txt
//            }            
//            func CustomerName(CName: String) -> UITextField {
//                let txt = UITextField()
//                txt.text = "\(CName)"
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.font = UIFont.systemFont(ofSize: 16)
//                txt.textAlignment = .left
//                txt.isUserInteractionEnabled = false
//                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
//                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
//                label.text = "Customer Name"
//                label.textColor = .darkGray
//                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
//                containerView.addSubview(label)
//                txt.leftView = containerView
//                txt.leftViewMode = .always
//
//                return txt
//            }
//            
//            func CustomerAddress(CAddress: String) -> UITextField {
//                let txt = UITextField()
//                txt.text = "\(CAddress)"
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.font = UIFont.systemFont(ofSize: 16)
//                txt.textAlignment = .left
//                txt.isUserInteractionEnabled = false // Make it non-editable
//                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
//                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 150, height: 50))
//                label.text = "Customer Address"
//                label.textColor = .darkGray
//                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
//                containerView.addSubview(label)          // Add label inside container
//                txt.leftView = containerView        // Set container view as leftView
//                txt.leftViewMode = .always
//
//                return txt
//            }
//            
//            func CustomePhNum(CPhNum: String) -> UITextField {
//                let txt = UITextField()
//                txt.text = "\(CPhNum)"
//                txt.textColor = .black
//                txt.backgroundColor = .TextField
//                txt.layer.cornerRadius = 15
//                txt.font = UIFont.systemFont(ofSize: 16)
//                txt.textAlignment = .left
//                txt.isUserInteractionEnabled = false // Make it non-editable
//                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
//                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 150, height: 50))
//                label.text = "Phone Number"
//                label.textColor = .darkGray
//                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
//                containerView.addSubview(label)          // Add label inside container
//                txt.leftView = containerView        // Set container view as leftView
//                txt.leftViewMode = .always
//
//                return txt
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
//                headtext.font = UIFont.systemFont(ofSize: 23, weight: .bold)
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
//            
//            
//            func createDetailLabel(text: String) -> UILabel {
//                let label = UILabel()
//                label.text = text
//                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
//                label.textColor = .darkGray
//                label.setContentHuggingPriority(.defaultHigh, for: .horizontal)
//                return label
//            }
//            
//            func createDetailValueLabel(text: String) -> UILabel {
//                let label = UILabel()
//                label.text = text
//                label.font = UIFont.systemFont(ofSize: 16)
//                label.textColor = .black
//                label.numberOfLines = 0
//                label.setContentHuggingPriority(.defaultLow, for: .horizontal)
//                return label
//            }
//            
//            func createDetailRow(label: UILabel, value: UILabel) -> UIStackView {
//                let stack = UIStackView(arrangedSubviews: [label, value])
//                stack.axis = .horizontal
//                stack.spacing = 10
//                stack.alignment = .top
//                return stack
//            }
//            
//            func Savebutton() -> UIButton {
//                let button = UIButton(type: .system)
//                button.setTitle("Save", for: .normal)
//                button.setTitleColor(.white, for: .normal)
//                button.backgroundColor = .SavedButton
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
////    Main
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        view.backgroundColor = .white
//        let logoImageView = UIImageView()
//        logoImageView.image = UIImage(named: "Logo")
//        logoImageView.contentMode = .scaleAspectFit
//        logoImageView.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(logoImageView)
//        
//        view.addSubview(scrollView)
//        scrollView.addSubview(contentView)
//        NSLayoutConstraint.activate([
//                logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -20),
//                logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//                logoImageView.widthAnchor.constraint(equalToConstant: 100),
//                logoImageView.heightAnchor.constraint(equalToConstant: 100),
//                
//                scrollView.topAnchor.constraint(equalTo: logoImageView.bottomAnchor),
//                scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//                scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//                scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
//                
//                contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
//                contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
//                contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
//                contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
//                contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
//            ])
//        
//        
//        let MainClass = MainContainerView()
//        MainClass.translatesAutoresizingMaskIntoConstraints = false
//        contentView.addSubview(MainClass)
//        
//        let Class = MainContainerView.AddProjectContainerView()
//        Class.translatesAutoresizingMaskIntoConstraints = false
//        contentView.addSubview(Class)
//        
//        
//        let View = MainClass.ViewContainer()
//        contentView.addSubview(View)
//        View.translatesAutoresizingMaskIntoConstraints = false
//        
//        let SubView = Class.SubViewContainer()
//        contentView.addSubview(SubView)
//        SubView.translatesAutoresizingMaskIntoConstraints = false
//                
//        NSLayoutConstraint.activate([
//            MainClass.topAnchor.constraint(equalTo: contentView.topAnchor),
//            MainClass.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
//            MainClass.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
//            MainClass.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
//            
//            View.topAnchor.constraint(equalTo: contentView.topAnchor),
//            View.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
//            View.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
//            View.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: 100),
//            
//            SubView.topAnchor.constraint(equalTo: View.topAnchor, constant: 80),
//            SubView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            SubView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            SubView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30),
//            contentView.heightAnchor.constraint(greaterThanOrEqualTo: view.heightAnchor, multiplier: 1)
//        ])
//        
//        let pageName = Class.Heading(ProjectName: "Estimated Price")
//        contentView.addSubview(pageName)
//        NSLayoutConstraint.activate([
//            pageName.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
//            pageName.centerXAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 120)
//        ])
//        
//        let area = Double(width) * Double(height)
//        
//        _ = Class.CustomerName(CName: name1.isEmpty ? "Unknown" : name1)
//        _ = Class.CustomerAddress(CAddress: address1.isEmpty ? "Unknown" : address1)
//        _ = Class.CustomePhNum(CPhNum: PNumber1.isEmpty ? "Unknown" : PNumber1)
//        
//        var Ceilingprice: Int = 0
//        var HookPrice: Double = 0
//        var Binding_Price: Double = 0
//        
//        switch ceiling1 {
//        case "Standard": Ceilingprice = 100
//        case "Vaulted": Ceilingprice = 150
//        case "Tray": Ceilingprice = 190
//        case "Aluminum": Ceilingprice = 210
//        case "Cathedral": Ceilingprice = 130
//        case "Beam": Ceilingprice = 125
//        default: Ceilingprice = 0
//        }
//        
//        switch hook1 {
//        case "C-Hooks": HookPrice = 5
//        case "S-Hooks": HookPrice = 7
//        case "Drop-Ceiling": HookPrice = 10
//        case "Screw-in-Hooks": HookPrice = 15
//        case "Hooks": HookPrice = 8
//        default: HookPrice = 0
//        }
//        
//        switch binding1 {
//        case "Hay": Binding_Price = 30
//        case "Coppered-Wired": Binding_Price = 20
//        default: Binding_Price = 0
//        }
//        
//        // Rest of the calculations can remain the same
//        HookPrice = HookPrice * area
//        Binding_Price = Binding_Price * area
//        let Initial_price: Double = (area * Double(Ceilingprice)) + HookPrice + Binding_Price
//        let Discount: Double = Initial_price/10
//        Total_Price = Initial_price - Discount
//        let Advance: Double = Total_Price/2
//
//        // For the text fields, you can now directly use the non-optional values
//        var text = Class.CustomerName(CName: name1.isEmpty ? "Unknown" : name1)
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 15, y: 25, width: 330, height: 50)
//
//        text = Class.CustomerAddress(CAddress: address1.isEmpty ? "Unknown" : address1)
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 15, y: 90, width: 330, height: 50)
//
//        text = Class.CustomePhNum(CPhNum: PNumber1.isEmpty ? "Unknown" : PNumber1)
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 15, y: 155, width: 330, height: 50)
//
//        text = Class.Area(Area: area)
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 15, y: 220, width: 330, height: 50)
//        
//        text = Class.Price_SQF(Price: Ceilingprice)
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 15, y: 285, width: 330, height: 50)
//        
//        text = Class.Quoted_Price(Initial_Price: Initial_price)
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 15, y: 350, width: 330, height: 50)
//        
//        text = Class.Discount(Discount_Price: Discount)
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 15, y: 415, width: 330, height: 50)
//        
//        text = Class.Total_Price(Total_Price: Total_Price)
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 15, y: 480, width: 330, height: 50)
//        
//        text = Class.Advance_Payment(Advance: Advance)
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 15, y: 545, width: 330, height: 50)
//        
//        text = Class.Balance_Amount(Balance_Amount: Advance)
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 15, y: 610, width: 330, height: 50)
//        
//        let Savebutton = Class.Savebutton()
//        SubView.addSubview(Savebutton)
//        NSLayoutConstraint.activate([
//            Savebutton.leftAnchor.constraint(equalTo: SubView.leftAnchor, constant: 25),
//            Savebutton.topAnchor.constraint(equalTo: text.bottomAnchor, constant: 30),
//            Savebutton.widthAnchor.constraint(equalToConstant: 130),
//            Savebutton.heightAnchor.constraint(equalToConstant: 60),
//            Savebutton.bottomAnchor.constraint(equalTo: SubView.bottomAnchor, constant: -35),
//        ])
//        let Cancelbutton = Class.Cancel()
//        SubView.addSubview(Cancelbutton)
//        NSLayoutConstraint.activate([
//            Cancelbutton.leftAnchor.constraint(equalTo: SubView.leftAnchor, constant: 215),
//            Cancelbutton.topAnchor.constraint(equalTo: text.bottomAnchor, constant: 30),
//            Cancelbutton.widthAnchor.constraint(equalToConstant: 130),
//            Cancelbutton.heightAnchor.constraint(equalToConstant: 60),
//            Cancelbutton.bottomAnchor.constraint(equalTo: SubView.bottomAnchor, constant: -35),
//        ])
//        Savebutton.addTarget(self, action: #selector(Save), for: .touchUpInside)
//        Cancelbutton.addTarget(self, action: #selector(Cancel), for: .touchUpInside)
//    }
//    @objc func Save() {
//        
//        let calculatedArea = Double(width) * Double(height)
//        
//        Total_Area.append(calculatedArea)
//        selectedCeilingCategory.append(ceiling1)
//        selectedHookCategory.append(hook1)
//        selectedBindingCategory.append(binding1)
//        Name.append(name1)
//        Address.append(address1)
//        Area.append(area1)
//        PhoneNumer.append(PNumber1)
//        TotalPrice.append(Total_Price)
//        StartDates.append(StDate)
//                
//        saveSelection()
//        
//        let alert = UIAlertController(title: "Success", message: "Your Data is Saved!", preferredStyle: .alert)
//        present(alert, animated: true)
//        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0){
//            alert.dismiss(animated: true)
//            let nav = HomePage()
//            nav.modalPresentationStyle = .fullScreen
//            self.present(nav, animated: false, completion: nil)
//        }
//    }
//    @objc func Cancel() {
//        
//        let alertController = UIAlertController(title: "Discard Project", message: "Are You sure you want to Exit?", preferredStyle: .alert)
//        let yesAction = UIAlertAction(title: "Yes", style: .destructive){ _ in
//            print(selectedHookCategory)
//            let Hnav = HomePage()
//            Hnav.modalPresentationStyle = .fullScreen
//            self.present(Hnav, animated: true, completion: nil)
//        }
//        let noAction = UIAlertAction(title: "No", style: .cancel, handler: nil)
//        alertController.addAction(yesAction)
//        alertController.addAction(noAction)
//        
//        present(alertController, animated: true)
//    }
//}
//#Preview{
//    CalculatedResult()
//}

import UIKit

class CalculatedResult: UIViewController {
    
    var ceiling1: String = ""
    var hook1: String = ""
    var binding1: String = ""
    var name1: String = ""
    var address1: String = ""
    var area1: String = ""
    var PNumber1: String = ""
    var width: Int = 0
    var height: Int = 0
    var Total_Price: Double = 0
    var StDate: Date = Date()
    var isUrgent: Bool = false
    var urgentPlan: String = ""
    
    
    let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.translatesAutoresizingMaskIntoConstraints = false
        sv.alwaysBounceVertical = true
        return sv
    }()
    
    let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // MARK: - Adaptive scaling
    func scaled(_ value: CGFloat) -> CGFloat {
        let deviceWidth = view.bounds.width
        if deviceWidth > 500 { // iPad or Mac
            return value * 1.5
        } else {
            return value
        }
    }
    
    class MainContainerView: UIView {
        func ViewContainer() -> UIView  {
            let view  = UIView()
            view.backgroundColor = .mainTop
            view.layer.masksToBounds = true
            view.translatesAutoresizingMaskIntoConstraints = false
            return view
        }
        class AddProjectContainerView: UIView {
            func SubViewContainer() -> UIView  {
                let view  = UIView()
                view.backgroundColor = .white
                view.layer.cornerRadius = 30
                view.layer.masksToBounds = true
                view.translatesAutoresizingMaskIntoConstraints = false
                return view
            }
            
//            // MARK: - Text Fields Factory
            func createFieldRow(labelText: String, valueText: String, scale: (CGFloat) -> CGFloat) -> UIView {
                let container = UIStackView()
                container.axis = .horizontal
                container.spacing = scale(10)
                container.alignment = .center
                container.distribution = .fillProportionally
                container.translatesAutoresizingMaskIntoConstraints = false

                let label = UILabel()
                label.text = labelText
                label.textColor = .darkGray
                label.font = UIFont.systemFont(ofSize: scale(16), weight: .bold)
                label.setContentHuggingPriority(.defaultHigh, for: .horizontal) // left stays fixed

                let value = UITextField()
                value.text = valueText
                value.textColor = .black
                value.backgroundColor = .TextField
                value.layer.cornerRadius = scale(15)
                value.font = UIFont.systemFont(ofSize: scale(16))
                value.textAlignment = .right
                value.isUserInteractionEnabled = false
                value.heightAnchor.constraint(equalToConstant: scale(60)).isActive = true

                container.addArrangedSubview(label)
                container.addArrangedSubview(value)

                return container
            }



            // MARK: - Heading
            func Heading(ProjectName: String) -> UIView {
                let containerView = UIView()
                containerView.layer.cornerRadius = 15
                containerView.backgroundColor = .white
                containerView.translatesAutoresizingMaskIntoConstraints = false
                
                let headtext = UILabel()
                headtext.text = ProjectName
                headtext.textColor = .black
                headtext.font = UIFont.systemFont(ofSize: 23, weight: .bold)
                headtext.textAlignment = .center
                headtext.translatesAutoresizingMaskIntoConstraints = false
                containerView.addSubview(headtext)
                
                NSLayoutConstraint.activate([
                    headtext.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
                    headtext.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
                    containerView.heightAnchor.constraint(equalToConstant: 50)
                ])
                
                return containerView
            }
            
            // MARK: - Buttons
            func Savebutton() -> UIButton {
                let button = UIButton(type: .system)
                button.setTitle("Save", for: .normal)
                button.setTitleColor(.white, for: .normal)
                button.backgroundColor = .SavedButton
                button.layer.cornerRadius = 18
                button.titleLabel?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
                button.translatesAutoresizingMaskIntoConstraints = false
                return button
            }
            func Cancel() -> UIButton {
                let button = UIButton(type: .system)
                button.setTitle("Cancel", for: .normal)
                button.setTitleColor(.white, for: .normal)
                button.backgroundColor = .AddButton
                button.layer.cornerRadius = 18
                button.titleLabel?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
                button.translatesAutoresizingMaskIntoConstraints = false
                return button
            }
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        // MARK: - Logo
        let logoImageView = UIImageView()
        logoImageView.image = UIImage(named: "Logo")
        logoImageView.contentMode = .scaleAspectFit
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(logoImageView)
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        NSLayoutConstraint.activate([
            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: scaled(100)),
            logoImageView.heightAnchor.constraint(equalToConstant: scaled(100)),
            
            scrollView.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 10),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
        
        let MainClass = MainContainerView()
        contentView.addSubview(MainClass)
        MainClass.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            MainClass.topAnchor.constraint(equalTo: contentView.topAnchor),
            MainClass.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            MainClass.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            MainClass.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
        
        let Class = MainContainerView.AddProjectContainerView()
        contentView.addSubview(Class)
        
        let SubView = Class.SubViewContainer()
        contentView.addSubview(SubView)
        NSLayoutConstraint.activate([
            SubView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 80),
            SubView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            SubView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            SubView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30)
        ])
        
        let pageName = Class.Heading(ProjectName: "Estimated Price")
        contentView.addSubview(pageName)
        NSLayoutConstraint.activate([
            pageName.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            pageName.centerXAnchor.constraint(equalTo: contentView.centerXAnchor)
        ])
        
        // MARK: - Calculate values
        let area = Double(width) * Double(height)
        var ceilingPrice: Int = 0
        var hookPrice: Double = 0
        var bindingPrice: Double = 0
        
        switch ceiling1 {
        case "Standard": ceilingPrice = 100
        case "Vaulted": ceilingPrice = 150
        case "Tray": ceilingPrice = 190
        case "Aluminum": ceilingPrice = 210
        case "Cathedral": ceilingPrice = 130
        case "Beam": ceilingPrice = 125
        default: ceilingPrice = 0
        }
        
        switch hook1 {
        case "C-Hooks": hookPrice = 5
        case "S-Hooks": hookPrice = 7
        case "Drop-Ceiling": hookPrice = 10
        case "Screw-in-Hooks": hookPrice = 15
        case "Hooks": hookPrice = 8
        default: hookPrice = 0
        }
        
        switch binding1 {
        case "Hay": bindingPrice = 30
        case "Coppered-Wired": bindingPrice = 20
        default: bindingPrice = 0
        }
        
        hookPrice = hookPrice * area
        bindingPrice = bindingPrice * area
        let initialPrice: Double = (area * Double(ceilingPrice)) + hookPrice + bindingPrice
        let discount: Double = initialPrice / 10
        Total_Price = initialPrice - discount
        let advance: Double = Total_Price / 2
        
        // MARK: - Fields Stack
        let fieldsStack = UIStackView()
        fieldsStack.axis = .vertical
        fieldsStack.spacing = scaled(15)
        fieldsStack.alignment = .fill
        fieldsStack.distribution = .fill
        fieldsStack.translatesAutoresizingMaskIntoConstraints = false
        SubView.addSubview(fieldsStack)
        
        let fieldValues = [
            ("Customer Name", name1.isEmpty ? "Unknown" : name1),
            ("Customer Address", address1.isEmpty ? "Unknown" : address1),
            ("Phone Number", PNumber1.isEmpty ? "Unknown" : PNumber1),
            ("Total Area", "\(area) ft²"),
            ("Per Square ft. Price", "\(ceilingPrice) Rs."),
            ("Initial Price", "\(initialPrice) Rs."),
            ("10% Discount", "\(discount) Rs."),
            ("Total Price", "\(Total_Price) Rs."),
            ("Advance 50%", "\(advance) Rs."),
            ("Balance", "\(advance) Rs.")
        ]
        for field in fieldValues {
            let row = Class.createFieldRow(labelText: field.0, valueText: field.1, scale: scaled)
                fieldsStack.addArrangedSubview(row)
        }

//
//        for field in fieldValues {
//            let tf = Class.createField(labelText: field.0, valueText: field.1)
//            fieldsStack.addArrangedSubview(tf)
//            tf.heightAnchor.constraint(equalToConstant: scaled(60)).isActive = true
//        }
        
        NSLayoutConstraint.activate([
            fieldsStack.topAnchor.constraint(equalTo: SubView.topAnchor, constant: 40),
            fieldsStack.leadingAnchor.constraint(equalTo: SubView.leadingAnchor, constant: 15),
            fieldsStack.trailingAnchor.constraint(equalTo: SubView.trailingAnchor, constant: -35)
        ])
        
        // MARK: - Buttons
        let saveButton = Class.Savebutton()
        let cancelButton = Class.Cancel()
        SubView.addSubview(saveButton)
        SubView.addSubview(cancelButton)
        
        NSLayoutConstraint.activate([
            saveButton.topAnchor.constraint(equalTo: fieldsStack.bottomAnchor, constant: 30),
            saveButton.leadingAnchor.constraint(equalTo: SubView.leadingAnchor, constant: 25),
            saveButton.widthAnchor.constraint(equalToConstant: scaled(130)),
            saveButton.heightAnchor.constraint(equalToConstant: scaled(60)),
            
            cancelButton.topAnchor.constraint(equalTo: fieldsStack.bottomAnchor, constant: 30),
            cancelButton.trailingAnchor.constraint(equalTo: SubView.trailingAnchor, constant: -25),
            cancelButton.widthAnchor.constraint(equalToConstant: scaled(130)),
            cancelButton.heightAnchor.constraint(equalToConstant: scaled(60)),
            cancelButton.bottomAnchor.constraint(equalTo: SubView.bottomAnchor, constant: -35)
        ])
        
        saveButton.addTarget(self, action: #selector(Save), for: .touchUpInside)
        cancelButton.addTarget(self, action: #selector(Cancel), for: .touchUpInside)
    }
    
    @objc func Save() {
        let calculatedArea = Double(width) * Double(height)
        Total_Area.append(calculatedArea)
        selectedCeilingCategory.append(ceiling1)
        selectedHookCategory.append(hook1)
        selectedBindingCategory.append(binding1)
        Name.append(name1)
        Address.append(address1)
        Area.append(area1)
        PhoneNumer.append(PNumber1)
        TotalPrice.append(Total_Price)
        StartDates.append(StDate)
        saveSelection()
        
        let alert = UIAlertController(title: "Success", message: "Your Data is Saved!", preferredStyle: .alert)
        present(alert, animated: true)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0){
            alert.dismiss(animated: true)
            let nav = HomePage()
            nav.modalPresentationStyle = .fullScreen
            self.present(nav, animated: false)
        }
    }
    
    @objc func Cancel() {
        let alertController = UIAlertController(title: "Discard Project", message: "Are You sure you want to Exit?", preferredStyle: .alert)
        let yesAction = UIAlertAction(title: "Yes", style: .destructive){ _ in
            let Hnav = HomePage()
            Hnav.modalPresentationStyle = .fullScreen
            self.present(Hnav, animated: true)
        }
        let noAction = UIAlertAction(title: "No", style: .cancel)
        alertController.addAction(yesAction)
        alertController.addAction(noAction)
        present(alertController, animated: true)
    }
}

#Preview{
    CalculatedResult()
}
