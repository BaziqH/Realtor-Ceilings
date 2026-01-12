//import UIKit
//
//var tempIndex: Int?
//
//protocol SavedProjectContainerViewDelegate: AnyObject {
//    func deleteItem(at index: Int)
//}
//
//class PendingProjectViewController: UIViewController, UIGestureRecognizerDelegate, SavedProjectContainerViewDelegate {
//    
//    enum DateFilterType {
//        case week
//        case month
//        case custom(startDate: Date, endDate: Date)
//    }
//    
//    let doneButton = UIButton(type: .system)
//    var viewHeightConstraint: NSLayoutConstraint?
//    
//    // Arrays to hold the data
//    var totalArea: [Double] = []
//    var totalPrice: [Double] = []
//    var CustomerArea: [String] = []
//    var ceilingCategory: [String] = []
//    var hookCategory: [String] = []
//    var bindingCategory: [String] = []
//    var CustomerName: [String] = []
//    var startdate: [Date] = []
//    var CustomerPhoneNumer: [String] = []
//    var CustomerAddress: [String] = []
//    
//    var filteredDates: [Date] = []
//    let filterIcon = UIButton(type: .system)
//    let filterPopupView = FilterPopupView()
//    let filterSegment = UISegmentedControl(items: ["Last 7 Days", "Last 30 Days", "Custom"])
//    
//    // For responsive design
//    private var isIPad: Bool {
//        return UIDevice.current.userInterfaceIdiom == .pad
//    }
//    
//    private var screenWidth: CGFloat {
//        return UIScreen.main.bounds.width
//    }
//    
//    private var screenHeight: CGFloat {
//        return UIScreen.main.bounds.height
//    }
//    
//    // Container view instance
//    let viewContainer = SavedProjectContainerView()
//
//    class SavedProjectContainerView: UIView {
//        
//        let scrollView = UIScrollView()
//        let contentView = UIView()
//        let stackView = UIStackView()
//        
//        weak var delegate: SavedProjectContainerViewDelegate?
//        
//        override init(frame: CGRect) {
//            super.init(frame: frame)
//            setupView()
//        }
//        
//        required init?(coder: NSCoder) {
//            super.init(coder: coder)
//            setupView()
//        }
//        
//        private func setupView() {
//            self.backgroundColor = .SavedProjectContainer
//            self.layer.masksToBounds = true
//            
//            // Setup scroll view
//            scrollView.translatesAutoresizingMaskIntoConstraints = false
//            addSubview(scrollView)
//            
//            // Setup content view
//            contentView.translatesAutoresizingMaskIntoConstraints = false
//            scrollView.addSubview(contentView)
//            
//            // Setup stack view for responsive layout
//            stackView.axis = .vertical
//            stackView.spacing = 16
//            stackView.alignment = .center
//            stackView.distribution = .fill
//            stackView.translatesAutoresizingMaskIntoConstraints = false
//            contentView.addSubview(stackView)
//            
//            NSLayoutConstraint.activate([
//                scrollView.topAnchor.constraint(equalTo: topAnchor),
//                scrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
//                scrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
//                scrollView.bottomAnchor.constraint(equalTo: bottomAnchor),
//                
//                contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
//                contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
//                contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
//                contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
//                contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
//                
//                stackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
//                stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
//                stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
//                stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16)
//            ])
//        }
//        
//        func Heading(ProjectCustomerName: String) -> UIView {
//            let containerView = UIView()
//            containerView.layer.cornerRadius = 15
//            containerView.backgroundColor = .white
//            containerView.translatesAutoresizingMaskIntoConstraints = false
//            
//            let headtext = UILabel()
//            headtext.text = "Current Orders"
//            headtext.textColor = .black
//            headtext.font = UIFont.systemFont(ofSize: UIFontMetrics.default.scaledValue(for: 24), weight: .bold)
//            headtext.textAlignment = .center
//            headtext.adjustsFontForContentSizeCategory = true
//            headtext.translatesAutoresizingMaskIntoConstraints = false
//            
//            containerView.addSubview(headtext)
//            
//            NSLayoutConstraint.activate([
//                headtext.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
//                headtext.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
//                containerView.heightAnchor.constraint(equalToConstant: 65),
//                containerView.widthAnchor.constraint(equalToConstant: 220)
//            ])
//            
//            return containerView
//        }
//        
//        func Blank_Screen() -> UIView {
//            let MessageView = UIView()
//            MessageView.layer.cornerRadius = 20
//            MessageView.translatesAutoresizingMaskIntoConstraints = false
//            MessageView.backgroundColor = .systemGray6
//            
//            let Msglabel = UILabel()
//            Msglabel.text = "There is no Current Order"
//            Msglabel.textColor = .black
//            Msglabel.font = UIFont.systemFont(ofSize: UIFontMetrics.default.scaledValue(for: 28), weight: .semibold)
//            Msglabel.textAlignment = .center
//            Msglabel.adjustsFontForContentSizeCategory = true
//            Msglabel.numberOfLines = 0
//            Msglabel.translatesAutoresizingMaskIntoConstraints = false
//            
//            MessageView.addSubview(Msglabel)
//            
//            NSLayoutConstraint.activate([
//                Msglabel.centerXAnchor.constraint(equalTo: MessageView.centerXAnchor),
//                Msglabel.centerYAnchor.constraint(equalTo: MessageView.centerYAnchor),
//                Msglabel.leadingAnchor.constraint(equalTo: MessageView.leadingAnchor, constant: 16),
//                Msglabel.trailingAnchor.constraint(equalTo: MessageView.trailingAnchor, constant: -16)
//            ])
//            
//            return MessageView
//        }
//        
//        func createProjectLabel(CustomerName: String, phone: String, CustomerAddress: String, index: Int) -> UIView {
//            let containerView = UIView()
//            containerView.layer.cornerRadius = 20
//            containerView.translatesAutoresizingMaskIntoConstraints = false
//            
//            // Stack view for labels
//            let stackView = UIStackView()
//            stackView.axis = .vertical
//            stackView.spacing = 8
//            stackView.translatesAutoresizingMaskIntoConstraints = false
//            
//            // CustomerName Label
//            let CustomerNameLabel = UILabel()
//            CustomerNameLabel.text = "Customer Name:  \(CustomerName)"
//            CustomerNameLabel.textColor = .black
//            CustomerNameLabel.font = UIFont.systemFont(ofSize: UIFontMetrics.default.scaledValue(for: 20), weight: .bold)
//            CustomerNameLabel.adjustsFontForContentSizeCategory = true
//            CustomerNameLabel.numberOfLines = 0
//            
//            // Phone Label
//            let phoneLabel = UILabel()
//            phoneLabel.text = "📞 : \(phone)"
//            phoneLabel.textColor = .darkGray
//            phoneLabel.font = UIFont.systemFont(ofSize: UIFontMetrics.default.scaledValue(for: 18), weight: .regular)
//            phoneLabel.adjustsFontForContentSizeCategory = true
//            
//            // Place CustomerName Label
//            let placeLabel = UILabel()
//            placeLabel.text = "📍 Location: \(CustomerAddress)"
//            placeLabel.textColor = .darkGray
//            placeLabel.font = UIFont.systemFont(ofSize: UIFontMetrics.default.scaledValue(for: 18), weight: .regular)
//            placeLabel.adjustsFontForContentSizeCategory = true
//            placeLabel.numberOfLines = 0
//            
//            stackView.addArrangedSubview(CustomerNameLabel)
//            stackView.addArrangedSubview(phoneLabel)
//            stackView.addArrangedSubview(placeLabel)
//            
//            // Trash icon
//            let trashImageView = UIImageView(image: UIImage(systemName: "trash"))
//            trashImageView.tintColor = .black
//            trashImageView.isUserInteractionEnabled = true
//            trashImageView.translatesAutoresizingMaskIntoConstraints = false
//            trashImageView.contentMode = .scaleAspectFit
//            trashImageView.tag = index
//            
//            containerView.addSubview(stackView)
//            containerView.addSubview(trashImageView)
//            containerView.backgroundColor = .systemGray6
//            
//            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(deleteTapped(_:)))
//            trashImageView.addGestureRecognizer(tapGesture)
//            
//            // Responsive constraints
//            NSLayoutConstraint.activate([
//                stackView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
//                stackView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
//                stackView.trailingAnchor.constraint(equalTo: trashImageView.leadingAnchor, constant: -16),
//                
//                trashImageView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
//                trashImageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
//                trashImageView.widthAnchor.constraint(equalToConstant: 30),
//                trashImageView.heightAnchor.constraint(equalToConstant: 30),
//                
//                containerView.heightAnchor.constraint(greaterThanOrEqualToConstant: 120),
//                containerView.widthAnchor.constraint(equalTo: self.widthAnchor, multiplier: 0.95)
//            ])
//            
//            return containerView
//        }
//
//        @objc func deleteTapped(_ sender: UITapGestureRecognizer) {
//            guard let trashImageView = sender.view as? UIImageView else { return }
//            let indexToDelete = trashImageView.tag
//            print(trashImageView.tag)
//            delegate?.deleteItem(at: indexToDelete)
//        }
//    }
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        view.backgroundColor = .white
//        title = "Pending Task"
//        
//        // Load data from UserDefaults
//        loadDataFromUserDefaults()
//        
//        setupLogo()
//        setupBackButton()
//        setupContainerView()
//        setupFilterIcon()
//        setupTapGesture()
//    }
//    
//    override func viewWillAppear(_ animated: Bool) {
//        super.viewWillAppear(animated)
//        // Reload data when view appears
//        loadDataFromUserDefaults()
//        refreshScreen()
//    }
//    
//    // Load data from UserDefaults
//    private func loadDataFromUserDefaults() {
//        totalArea = UserDefaults.standard.array(forKey: "Total_Area") as? [Double] ?? []
//        totalPrice = UserDefaults.standard.array(forKey: "TotalPrice") as? [Double] ?? []
//        CustomerArea = UserDefaults.standard.array(forKey: "Area") as? [String] ?? []
//        ceilingCategory = UserDefaults.standard.array(forKey: "CeilingCategory") as? [String] ?? []
//        hookCategory = UserDefaults.standard.array(forKey: "HookCategory") as? [String] ?? []
//        bindingCategory = UserDefaults.standard.array(forKey: "BindingCategory") as? [String] ?? []
//        CustomerName = UserDefaults.standard.array(forKey: "Name") as? [String] ?? []
//        startdate = UserDefaults.standard.array(forKey: "StartDates") as? [Date] ?? []
//        CustomerPhoneNumer = UserDefaults.standard.array(forKey: "PhoneNumber") as? [String] ?? []
//        CustomerAddress = UserDefaults.standard.array(forKey: "Address") as? [String] ?? []
//        
//        print("Loaded data: \(CustomerName.count) projects")
//    }
//    
//    private func setupLogo() {
//        let logoImageView = UIImageView()
//        logoImageView.image = UIImage(named: "Logo")
//        logoImageView.contentMode = .scaleAspectFit
//        logoImageView.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(logoImageView)
//        
//        NSLayoutConstraint.activate([
//            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: isIPad ? 10 : -20),
//            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            logoImageView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: isIPad ? 0.15 : 0.3),
//            logoImageView.heightAnchor.constraint(equalTo: logoImageView.widthAnchor)
//        ])
//    }
//    
//    private func setupBackButton() {
//        let backButton = UIButton(type: .system)
//        backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
//        backButton.configuration = UIButton.Configuration.plain()
//        backButton.configuration?.imagePlacement = .leading
//        backButton.configuration?.baseForegroundColor = .black
//        
//        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
//        backButton.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(backButton)
//        
//        // Make back button larger on iPad
//        let buttonSize: CGFloat = isIPad ? 44 : 24
//        
//        NSLayoutConstraint.activate([
//            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: isIPad ? 30 : 15),
//            backButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: isIPad ? 30 : 16),
//            backButton.widthAnchor.constraint(equalToConstant: buttonSize),
//            backButton.heightAnchor.constraint(equalToConstant: buttonSize)
//        ])
//    }
//    
//    private func setupContainerView() {
//        viewContainer.delegate = self
//        viewContainer.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(viewContainer)
//        
//        NSLayoutConstraint.activate([
//            viewContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//            viewContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//            viewContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
//            viewContainer.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: isIPad ? 120 : 80)
//        ])
//        
//        let pageCustomerName = viewContainer.Heading(ProjectCustomerName: "Pending Task")
//        viewContainer.addSubview(pageCustomerName)
//        
//        NSLayoutConstraint.activate([
//            pageCustomerName.centerXAnchor.constraint(equalTo: viewContainer.centerXAnchor),
//            pageCustomerName.topAnchor.constraint(equalTo: viewContainer.topAnchor, constant: isIPad ? 40 : 16)
//        ])
//        
//        // Populate the container with data
//        populateContainerWithData()
//        
//        setupUI()
//    }
//    
//    private func populateContainerWithData() {
//        // Clear existing views
//        viewContainer.stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
//        
//        // Check if we have data to show
//        if !CustomerName.isEmpty {
//            for (index, customerName) in CustomerName.enumerated() {
//                // Safely get data for each index
//                let phoneNumber = index < CustomerPhoneNumer.count ? CustomerPhoneNumer[index] : "N/A"
//                let placeName = index < CustomerAddress.count ? CustomerAddress[index] : "Unknown"
//                
//                let projectLabel = viewContainer.createProjectLabel(
//                    CustomerName: customerName,
//                    phone: phoneNumber,
//                    CustomerAddress: placeName,
//                    index: index
//                )
//                projectLabel.tag = index
//                viewContainer.stackView.addArrangedSubview(projectLabel)
//                
//                // Set width constraint for iPad to prevent it from being too wide
//                if isIPad {
//                    projectLabel.widthAnchor.constraint(lessThanOrEqualToConstant: 800).isActive = true
//                }
//                
//                let tapGesture = UITapGestureRecognizer(target: self, action: #selector(SavedScreen(_:)))
//                projectLabel.addGestureRecognizer(tapGesture)
//            }
//        } else {
//            let ShowMsg = viewContainer.Blank_Screen()
//            viewContainer.stackView.addArrangedSubview(ShowMsg)
//            
//            // Center the message in the container
//            NSLayoutConstraint.activate([
//                ShowMsg.centerXAnchor.constraint(equalTo: viewContainer.centerXAnchor),
//                ShowMsg.centerYAnchor.constraint(equalTo: viewContainer.centerYAnchor),
//                ShowMsg.widthAnchor.constraint(equalTo: viewContainer.widthAnchor, multiplier: 0.9),
//                ShowMsg.heightAnchor.constraint(equalToConstant: isIPad ? 120 : 70)
//            ])
//            
//            print("No projects found, showing blank screen message")
//        }
//    }
//    
//    private func setupFilterIcon() {
//        filterIcon.setImage(UIImage(systemName: "slider.horizontal.3"), for: .normal)
//        filterIcon.addTarget(self, action: #selector(showFilterPopup), for: .touchUpInside)
//        filterIcon.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(filterIcon)
//        
//        // Make filter icon larger on iPad
//        let iconSize: CGFloat = isIPad ? 44 : 24
//        
//        NSLayoutConstraint.activate([
//            filterIcon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: isIPad ? 30 : 20),
//            filterIcon.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: isIPad ? -30 : -20),
//            filterIcon.widthAnchor.constraint(equalToConstant: iconSize),
//            filterIcon.heightAnchor.constraint(equalToConstant: iconSize)
//        ])
//    }
//    
//    @objc func SavedScreen(_ sender: UITapGestureRecognizer) {
//        guard let tappedView = sender.view else { return }
//        print("Tapped view with tag: \(tappedView.tag)")
//        
//        let tappedIndex = tappedView.tag
//        guard tappedIndex < CustomerName.count else {
//            print("Error: Tapped index \(tappedIndex) is out of bounds")
//            return
//        }
//        
//        tempIndex = tappedIndex
//        print("Tapped project index: \(tempIndex ?? 0)")
//        
//        // Navigate to detail screen
//        let nav = Pending_Project_Detail()
//        nav.modalPresentationStyle = .fullScreen
//        self.present(nav, animated: false, completion: nil)
//    }
//    
//    @objc func backButtonTapped() {
//        let nav = HomePage()
//        nav.modalPresentationStyle = .fullScreen
//        self.present(nav, animated: false, completion: nil)
//    }
//    
//    func setupTapGesture() {
//        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
//        tapGesture.delegate = self
//        view.addGestureRecognizer(tapGesture)
//    }
//    
//    @objc func handleTap(_ gesture: UITapGestureRecognizer) {
//        if !filterPopupView.frame.contains(gesture.location(in: view)) && !filterPopupView.isHidden {
//            filterPopupView.isHidden = true
//        }
//    }
//    
//    @objc func showFilterPopup() {
//        filterPopupView.isHidden = false
//        filterSegment.selectedSegmentIndex = 0
//        filterPopupView.datePicker.isHidden = true
//        filterPopupView.fromButton.isHidden = true
//        filterPopupView.toButton.isHidden = true
//        viewHeightConstraint?.constant = isIPad ? 250 : 150
//    }
//    
//    @objc func doneButtonTapped() {
//        filterPopupView.isHidden = true
//
//        let selectedSegmentIndex = filterSegment.selectedSegmentIndex
//
//        switch selectedSegmentIndex {
//        case 0:
//            didApplyFilter(filterType: .week)
//        case 1:
//            didApplyFilter(filterType: .month)
//        case 2:
//            if let startDate = filterPopupView.startDate, let endDate = filterPopupView.endDate {
//                didApplyFilter(filterType: .custom(startDate: startDate, endDate: endDate))
//            } else {
//                print("Invalid start or end date")
//            }
//        default:
//            break
//        }
//    }
//    
//    @objc func filterChanged(_ sender: UISegmentedControl) {
//        switch sender.selectedSegmentIndex {
//        case 0:
//            filteredDates = filterData(by: .week)
//            filterPopupView.datePicker.isHidden = true
//            filterPopupView.fromButton.isHidden = true
//            filterPopupView.toButton.isHidden = true
//            viewHeightConstraint?.constant = isIPad ? 250 : 150
//        case 1:
//            filteredDates = filterData(by: .month)
//            filterPopupView.datePicker.isHidden = true
//            filterPopupView.fromButton.isHidden = true
//            filterPopupView.toButton.isHidden = true
//            viewHeightConstraint?.constant = isIPad ? 250 : 150
//        case 2:
//            showCustomFilterPopup()
//            filterPopupView.fromButton.isHidden = false
//            filterPopupView.toButton.isHidden = false
//        default:
//            break
//        }
//    }
//    
//    func deleteItem(at index: Int) {
//        let alertController = UIAlertController(title: "Delete Project", message: "Are You sure you want to delete?", preferredStyle: .alert)
//        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
//        let deleteAction = UIAlertAction(title: "Delete", style: .destructive) { [weak self] _ in
//            guard let self = self, index < self.CustomerName.count else { return }
//            
//            // Remove data from all arrays
//            if index < self.totalArea.count { self.totalArea.remove(at: index) }
//            if index < self.totalPrice.count { self.totalPrice.remove(at: index) }
//            if index < self.CustomerArea.count { self.CustomerArea.remove(at: index) }
//            if index < self.ceilingCategory.count { self.ceilingCategory.remove(at: index) }
//            if index < self.hookCategory.count { self.hookCategory.remove(at: index) }
//            if index < self.bindingCategory.count { self.bindingCategory.remove(at: index) }
//            if index < self.CustomerName.count { self.CustomerName.remove(at: index) }
//            if index < self.startdate.count { self.startdate.remove(at: index) }
//            if index < self.CustomerPhoneNumer.count { self.CustomerPhoneNumer.remove(at: index) }
//            if index < self.CustomerAddress.count { self.CustomerAddress.remove(at: index) }
//            
//            // Save updated arrays to UserDefaults
//            self.saveDataToUserDefaults()
//            
//            // Refresh the screen
//            self.refreshScreen()
//        }
//        
//        alertController.addAction(cancelAction)
//        alertController.addAction(deleteAction)
//        self.present(alertController, animated: false, completion: nil)
//    }
//    
//    private func saveDataToUserDefaults() {
//        UserDefaults.standard.set(totalArea, forKey: "Total_Area")
//        UserDefaults.standard.set(totalPrice, forKey: "TotalPrice")
//        UserDefaults.standard.set(CustomerArea, forKey: "Area")
//        UserDefaults.standard.set(ceilingCategory, forKey: "CeilingCategory")
//        UserDefaults.standard.set(hookCategory, forKey: "HookCategory")
//        UserDefaults.standard.set(bindingCategory, forKey: "BindingCategory")
//        UserDefaults.standard.set(CustomerName, forKey: "Name")
//        UserDefaults.standard.set(startdate, forKey: "StartDates")
//        UserDefaults.standard.set(CustomerPhoneNumer, forKey: "PhoneNumber")
//        UserDefaults.standard.set(CustomerAddress, forKey: "Address")
//        
//        print("Data saved to UserDefaults")
//    }
//    
//    func showCustomFilterPopup() {
//        filterPopupView.constraints.forEach { constraint in
//            if constraint.firstAttribute == .height {
//                constraint.constant = isIPad ? 550 : 430
//            }
//        }
//        filterPopupView.datePicker.isHidden = false
//        filterPopupView.isHidden = false
//    }
//    
//    func setupUI() {
//        
//        doneButton.setTitle("Done", for: .normal)
//        doneButton.addTarget(self, action: #selector(doneButtonTapped), for: .touchUpInside)
//        doneButton.translatesAutoresizingMaskIntoConstraints = false
//        filterPopupView.addSubview(doneButton)
//        doneButton.setTitle("Done", for: .normal)
//        
//        // Make done button larger on iPad
//        let buttonFontSize: CGFloat = isIPad ? 20 : 17
//        doneButton.titleLabel?.font = UIFont.systemFont(ofSize: buttonFontSize, weight: .semibold)
//        
//        NSLayoutConstraint.activate([
//            doneButton.centerXAnchor.constraint(equalTo: filterPopupView.centerXAnchor),
//            doneButton.bottomAnchor.constraint(equalTo: filterPopupView.bottomAnchor, constant: isIPad ? -20 : -10)
//        ])
//        
//        filterIcon.setImage(UIImage(systemName: "slider.horizontal.3"), for: .normal)
//        filterIcon.addTarget(self, action: #selector(showFilterPopup), for: .touchUpInside)
//        filterIcon.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(filterIcon)
//        
//        NSLayoutConstraint.activate([
//            filterIcon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: isIPad ? 30 : 20),
//            filterIcon.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: isIPad ? -30 : -20)
//        ])
//
//        viewHeightConstraint = filterPopupView.heightAnchor.constraint(equalToConstant: isIPad ? 250 : 150)
//        viewHeightConstraint?.isActive = true
//        
//        filterPopupView.backgroundColor = .white
//        filterPopupView.layer.cornerRadius = 10
//        filterPopupView.translatesAutoresizingMaskIntoConstraints = false
//        filterPopupView.isHidden = true
//        view.addSubview(filterPopupView)
//
//        NSLayoutConstraint.activate([
//            filterPopupView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            filterPopupView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
//            filterPopupView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: isIPad ? 0.5 : 0.8),
//            filterPopupView.heightAnchor.constraint(equalToConstant: isIPad ? 250 : 150)
//        ])
//
//        filterSegment.selectedSegmentIndex = 0
//        filterSegment.addTarget(self, action: #selector(filterChanged(_:)), for: .valueChanged)
//        filterSegment.translatesAutoresizingMaskIntoConstraints = false
//        filterPopupView.addSubview(filterSegment)
//
//        // Adjust font size for iPad
//        if isIPad {
//            filterSegment.setTitleTextAttributes([NSAttributedString.Key.font: UIFont.systemFont(ofSize: 18)], for: .normal)
//        }
//
//        NSLayoutConstraint.activate([
//            filterSegment.centerXAnchor.constraint(equalTo: filterPopupView.centerXAnchor),
//            filterSegment.topAnchor.constraint(equalTo: filterPopupView.topAnchor, constant: isIPad ? 30 : 20),
//            filterSegment.widthAnchor.constraint(equalTo: filterPopupView.widthAnchor, multiplier: 0.9),
//            filterSegment.heightAnchor.constraint(equalToConstant: isIPad ? 50 : 40)
//        ])
//    }
//
//    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
//        if let tappedView = touch.view {
//            print("Tapped View: \(tappedView)")
//            if tappedView.isDescendant(of: filterPopupView.datePicker) {
//                print("Date Picker tapped, returning false")
//                return false
//            }
//        }
//        return true
//    }
//
//    func filterData(by filterType: DateFilterType) -> [Date] {
//        let calendar = Calendar.current
//        let now = Date()
//        var startDate: Date?
//        var endDate: Date?
//
//        switch filterType {
//        case .week:
//            startDate = calendar.date(byAdding: .day, value: -7, to: now)
//            endDate = now
//        case .month:
//            startDate = calendar.date(byAdding: .month, value: -1, to: now)
//            endDate = now
//        case .custom(let customStartDate, let customEndDate):
//            startDate = customStartDate
//            endDate = customEndDate
//        }
//
//        guard let startDate = startDate, let endDate = endDate else {
//            return []
//        }
//
//        return startdate.filter { projectDate in
//            return projectDate >= startDate && projectDate <= endDate
//        }
//    }
//    
//    func updateUIWithFilteredData() {
//        // Clear existing views
//        viewContainer.stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
//
//        let filteredArea: [Double] = filteredDates.compactMap { date in
//            if let index = startdate.firstIndex(of: date), index < totalArea.count {
//                return totalArea[index]
//            }
//            return nil
//        }
//        
//        if !filteredArea.isEmpty {
//            for (index, _) in filteredArea.enumerated() {
//                let customerName = index < CustomerName.count ? CustomerName[index] : "Unknown"
//                let phoneNumber = index < CustomerPhoneNumer.count ? CustomerPhoneNumer[index] : "N/A"
//                let PlaceName = index < CustomerAddress.count ? CustomerAddress[index] : "Unknown"
//                
//                let projectLabel = viewContainer.createProjectLabel(
//                    CustomerName: customerName,
//                    phone: phoneNumber,
//                    CustomerAddress: PlaceName,
//                    index: index
//                )
//                projectLabel.tag = index
//                viewContainer.stackView.addArrangedSubview(projectLabel)
//                
//                // Set width constraint for iPad to prevent it from being too wide
//                if isIPad {
//                    projectLabel.widthAnchor.constraint(lessThanOrEqualToConstant: 800).isActive = true
//                }
//                
//                let tapGesture = UITapGestureRecognizer(target: self, action: #selector(SavedScreen(_:)))
//                projectLabel.addGestureRecognizer(tapGesture)
//            }
//        } else {
//            let alert = UIAlertController(title: "Not Found!", message: "No data found", preferredStyle: .alert)
//            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { [weak self] (_) in
//                self?.refreshScreen()
//            }))
//            self.present(alert, animated: true, completion: nil)
//        }
//    }
//    
//    func refreshScreen() {
//        // Reload data
//        loadDataFromUserDefaults()
//        
//        // Clear the container
//        viewContainer.stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
//        
//        // Repopulate with updated data
//        populateContainerWithData()
//        
//        print("Screen refreshed")
//    }
//    
//    func didApplyFilter(filterType: DateFilterType) {
//        filteredDates = filterData(by: filterType)
//        updateUIWithFilteredData()
//        filterPopupView.isHidden = true
//    }
//    
//    func showDatePicker() {
//        let startDatePicker = UIDatePicker()
//        startDatePicker.datePickerMode = .date
//        startDatePicker.preferredDatePickerStyle = .inline
//        startDatePicker.translatesAutoresizingMaskIntoConstraints = false
//
//        let endDatePicker = UIDatePicker()
//        endDatePicker.datePickerMode = .date
//        endDatePicker.preferredDatePickerStyle = .inline
//        endDatePicker.translatesAutoresizingMaskIntoConstraints = false
//
//        let alert = UIAlertController(title: "Select Date Range", message: "\n\n\n\n\n\n\n\n\n", preferredStyle: .alert)
//
//        alert.view.addSubview(startDatePicker)
//        alert.view.addSubview(endDatePicker)
//
//        NSLayoutConstraint.activate([
//            startDatePicker.topAnchor.constraint(equalTo: alert.view.topAnchor, constant: 50),
//            startDatePicker.leadingAnchor.constraint(equalTo: alert.view.leadingAnchor, constant: 20),
//            startDatePicker.trailingAnchor.constraint(equalTo: alert.view.trailingAnchor, constant: -20),
//            
//            endDatePicker.topAnchor.constraint(equalTo: startDatePicker.bottomAnchor, constant: 20),
//            endDatePicker.leadingAnchor.constraint(equalTo: alert.view.leadingAnchor, constant: 20),
//            endDatePicker.trailingAnchor.constraint(equalTo: alert.view.trailingAnchor, constant: -20)
//        ])
//
//        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { _ in
//            let startDate = startDatePicker.date
//            let endDate = endDatePicker.date
//            self.filteredDates = self.filterData(by: .custom(startDate: startDate, endDate: endDate))
//        }))
//
//        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
//
//        present(alert, animated: true, completion: nil)
//    }
//}
//
//extension String {
//    func toDate(withFormat format: String = "MM/dd/yyyy") -> Date? {
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = format
//        return dateFormatter.date(from: self)
//    }
//}
//
//#Preview{
//    PendingProjectViewController()
//}
//



//import UIKit
//
//var tempIndex: Int?
//
//// Add protocol definition
//protocol SavedProjectContainerViewDelegate: AnyObject {
//    func deleteItem(at index: Int)
//}
//
//class PendingProjectViewController: UIViewController, UIGestureRecognizerDelegate, SavedProjectContainerViewDelegate {
//    
//    enum DateFilterType {
//        case week
//        case month
//        case custom(startDate: Date, endDate: Date)
//    }
//    let doneButton = UIButton(type: .system)
//    var viewHeightConstraint: NSLayoutConstraint?
//    
//    var totalArea = UserDefaults.standard.array(forKey: "Total_Area") as? [Double] ?? []
//    var totalPrice = UserDefaults.standard.array(forKey: "TotalPrice") as? [Double] ?? []
//    var CustomerArea = UserDefaults.standard.array(forKey: "Area") as? [String] ?? []
//    var ceilingCategory = UserDefaults.standard.array(forKey: "CeilingCategory") as? [String] ?? []
//    var hookCategory = UserDefaults.standard.array(forKey: "HookCategory") as? [String] ?? []
//    var bindingCategory = UserDefaults.standard.array(forKey: "BindingCategory") as? [String] ?? []
//    var CustomerName = UserDefaults.standard.array(forKey: "Name") as? [String] ?? []
//    var startdate = UserDefaults.standard.array(forKey: "StartDates") as? [Date] ?? []
//    var CustomerPhoneNumer = UserDefaults.standard.array(forKey: "PhoneNumber") as? [String] ?? []
//    var CustomerAddress = UserDefaults.standard.array(forKey: "Address") as? [String] ?? []
//    var filteredDates: [Date] = []
//    let filterIcon = UIButton(type: .system)
//    let filterPopupView = FilterPopupView() // Your popup view
//    let filterSegment = UISegmentedControl(items: ["Last 7 Days", "Last 30 Days", "Custom"])
//
//    class SavedProjectContainerView: UIView {
//        
//        let scrollView = UIScrollView()
//        let contentView = UIView()
//        
//        weak var delegate: SavedProjectContainerViewDelegate?
//        override init(frame: CGRect) {
//            super.init(frame: frame)
//            setupView()
//        }
//        required init?(coder: NSCoder) {
//            super.init(coder: coder)
//            setupView()
//        }
//        private func setupView() {
//            self.backgroundColor = .SavedProjectContainer
//            self.layer.masksToBounds = true
//        }
//        func Heading(ProjectCustomerName: String) -> UIView {
//            let containerView = UIView()
//            containerView.layer.cornerRadius = 15
//            containerView.backgroundColor = .white
//            containerView.translatesAutoresizingMaskIntoConstraints = false
//            let headtext = UILabel()
//            headtext.text = "Current Orders"
//            headtext.textColor = .black
//            headtext.font = UIFont.systemFont(ofSize: 20, weight: .bold)
//            headtext.textAlignment = .center
//            headtext.translatesAutoresizingMaskIntoConstraints = false
//            containerView.addSubview(headtext)
//            NSLayoutConstraint.activate([
//                headtext.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
//                headtext.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
//                containerView.heightAnchor.constraint(equalToConstant: 55),
//                containerView.widthAnchor.constraint(equalToConstant: 180),
//            ])
//            return containerView
//        }
//        
//        func Blank_Screen() -> UIView {
//            
//            let MessageView = UIView()
//            MessageView.layer.cornerRadius = 20
//            MessageView.translatesAutoresizingMaskIntoConstraints = false
//            MessageView.backgroundColor = .systemGray6
//            let Msglabel = UILabel()
//            Msglabel.text = " There is no Current Order"
//            Msglabel.textColor = .black
//            Msglabel.font = UIFont.systemFont(ofSize: 23, weight: .semibold)
//            Msglabel.textAlignment = .center
//            Msglabel.translatesAutoresizingMaskIntoConstraints = false
//            MessageView.addSubview(Msglabel)
//            NSLayoutConstraint.activate([
//                Msglabel.centerXAnchor.constraint(equalTo: MessageView.centerXAnchor),
//                Msglabel.centerYAnchor.constraint(equalTo: MessageView.centerYAnchor),
//                Msglabel.leadingAnchor.constraint(equalTo: MessageView.leadingAnchor, constant: 16),
//                Msglabel.trailingAnchor.constraint(equalTo: MessageView.trailingAnchor, constant: -16)
//            ])
//            return MessageView
//        }
//        
//        func createProjectLabel(CustomerName: String, phone: String, CustomerAddress: String, index: Int) -> UIView {
//            let containerView = UIView()
//            containerView.layer.cornerRadius = 20
//            containerView.translatesAutoresizingMaskIntoConstraints = false
//            
//            // Stack view for labels
//            let stackView = UIStackView()
//            stackView.axis = .vertical
//            stackView.spacing = 4
//            stackView.translatesAutoresizingMaskIntoConstraints = false
//            
//            // CustomerName Label
//            let CustomerNameLabel = UILabel()
//            CustomerNameLabel.text = "Customer Name:  \(CustomerName)"
//            CustomerNameLabel.textColor = .black
//            CustomerNameLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
//            
//            // Phone Label
//            let phoneLabel = UILabel()
//            phoneLabel.text = "📞 : \(phone)"
//            phoneLabel.textColor = .darkGray
//            phoneLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
//            
//            // Place CustomerName Label
//            let placeLabel = UILabel()
//            placeLabel.text = "📍 Location: \(CustomerAddress)"
//            placeLabel.textColor = .darkGray
//            placeLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
//            
//            stackView.addArrangedSubview(CustomerNameLabel)
//            stackView.addArrangedSubview(phoneLabel)
//            stackView.addArrangedSubview(placeLabel)
//            
//            // Trash icon
//            let trashImageView = UIImageView(image: UIImage(systemName: "trash"))
//            trashImageView.tintColor = .black
//            trashImageView.isUserInteractionEnabled = true
//            trashImageView.translatesAutoresizingMaskIntoConstraints = false
//            trashImageView.contentMode = .scaleAspectFit
//            trashImageView.tag = index
//            
//            containerView.addSubview(stackView)
//            containerView.addSubview(trashImageView)
//            containerView.backgroundColor = .systemGray6
//            
//            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(deleteTapped(_:)))
//            trashImageView.addGestureRecognizer(tapGesture)
//            
//            NSLayoutConstraint.activate([
//                stackView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
//                stackView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
//                stackView.trailingAnchor.constraint(equalTo: trashImageView.leadingAnchor, constant: -10),
//                
//                trashImageView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
//                trashImageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
//                trashImageView.widthAnchor.constraint(equalToConstant: 24),
//                trashImageView.heightAnchor.constraint(equalToConstant: 24),
//                
//                containerView.heightAnchor.constraint(equalToConstant: 100),
//                containerView.widthAnchor.constraint(equalToConstant: 370)
//            ])
//            
//            return containerView
//        }
//
//        @objc func deleteTapped(_ sender: UITapGestureRecognizer) {
//                guard let trashImageView = sender.view as? UIImageView else { return }
//            let indexToDelete = trashImageView.tag
//            print(trashImageView.tag)
//                delegate?.deleteItem(at: indexToDelete)
//        }
//    }
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        view.backgroundColor = .white
//        title = "Pending Task"
//        let logoImageView = UIImageView()
//        logoImageView.image = UIImage(named: "Logo")
//        logoImageView.contentMode = .scaleAspectFit
//        logoImageView.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(logoImageView)
//        
//        
//        NSLayoutConstraint.activate([
//            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -20),
//            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor), //constant: 140),
//            logoImageView.widthAnchor.constraint(equalToConstant: 100),
//            logoImageView.heightAnchor.constraint(equalToConstant: 100)
//        ])
//        
//        let backButton = UIButton(type: .system)
//        backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
//        backButton.configuration = UIButton.Configuration.plain()
//        backButton.configuration?.imagePlacement = .leading
//        backButton.configuration?.baseForegroundColor = .black
//        
//        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
//        backButton.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(backButton)
//        
//        NSLayoutConstraint.activate([
//            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 15),
//            backButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 10)
//        ])
//        let viewContainer = SavedProjectContainerView()
//        viewContainer.delegate = self
//        viewContainer.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(viewContainer)
//        NSLayoutConstraint.activate([
//            viewContainer.leftAnchor.constraint(equalTo: view.leftAnchor),
//            viewContainer.rightAnchor.constraint(equalTo: view.rightAnchor),
//            viewContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
//            viewContainer.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.857)
//        ])
//        let pageCustomerName = viewContainer.Heading(ProjectCustomerName: "Pending Task")
//        view.addSubview(pageCustomerName)
//        
//        NSLayoutConstraint.activate([
//            pageCustomerName.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: -94),
//            pageCustomerName.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -263)
//        ])
//
//        setupTapGesture()
//        
//        let ScrollView = UIScrollView()
//        viewContainer.addSubview(ScrollView)
//        ScrollView.translatesAutoresizingMaskIntoConstraints = false
//        ScrollView.alwaysBounceVertical = true
//        NSLayoutConstraint.activate([
//            ScrollView.topAnchor.constraint(equalTo: pageCustomerName.bottomAnchor, constant: 0),
//            ScrollView.leftAnchor.constraint(equalTo: viewContainer.leftAnchor),
//            ScrollView.rightAnchor.constraint(equalTo: viewContainer.rightAnchor),
//            ScrollView.bottomAnchor.constraint(equalTo: viewContainer.bottomAnchor),
//            ScrollView.heightAnchor.constraint(equalTo: viewContainer.heightAnchor)
//        ])
//        let totalArea = UserDefaults.standard.array(forKey: "Total_Area") as? [Double] ?? []
//        if !totalArea.isEmpty {
//            for (index, _) in totalArea.enumerated() {
//                let customerName = index < CustomerName.count ? CustomerName[index] : "Unknown"
//                let phoneNumber = index < CustomerPhoneNumer.count ? CustomerPhoneNumer[index] : "N/A"
//                let PlaceName = index < CustomerAddress.count ? CustomerAddress[index] : "Unknown"
//                let projectLabel = viewContainer.createProjectLabel(
//                    CustomerName: customerName,
//                    phone: phoneNumber,
//                    CustomerAddress: PlaceName,
//                    index: index
//                )
//                projectLabel.tag = index
//                ScrollView.addSubview(projectLabel)
//                
//                NSLayoutConstraint.activate([
//                    projectLabel.centerXAnchor.constraint(equalTo: ScrollView.centerXAnchor),
//                    projectLabel.topAnchor.constraint(equalTo: ScrollView.topAnchor, constant: CGFloat(20 + (index * 110)))
//                ])
//                
//                let tapGesture = UITapGestureRecognizer(target: self, action: #selector(SavedScreen(_:)))
//                projectLabel.addGestureRecognizer(tapGesture)
//            }
//            
//            if let lastSubview = ScrollView.subviews.last {
//                lastSubview.bottomAnchor.constraint(equalTo: ScrollView.bottomAnchor, constant: -20).isActive = true
//            }
//        }
//        else{
//            let ShowMsg = viewContainer.Blank_Screen()
//            view.addSubview(ShowMsg)
//            NSLayoutConstraint.activate([
//                ShowMsg.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//                ShowMsg.centerYAnchor.constraint(equalTo: view.centerYAnchor),
//                ShowMsg.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.85),
//                ShowMsg.heightAnchor.constraint(equalToConstant: 70)
//            ])
//        }
//        setupUI()
//    }
//    
//    // Add missing method implementations
//    @objc func backButtonTapped() {
//        let nav = HomePage()
//        nav.modalPresentationStyle = .fullScreen
//        self.present(nav, animated: false, completion: nil)
//    }
//    
//    func setupTapGesture() {
//        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
//        tapGesture.delegate = self
//        view.addGestureRecognizer(tapGesture)
//    }
//    
//    @objc func handleTap(_ gesture: UITapGestureRecognizer) {
//        if !filterPopupView.frame.contains(gesture.location(in: view)) && !filterPopupView.isHidden {
//            filterPopupView.isHidden = true
//        }
//    }
//    
//    @objc func showFilterPopup() {
//        filterPopupView.isHidden = false
//        filterSegment.selectedSegmentIndex = 0
//        filterPopupView.datePicker.isHidden = true
//        filterPopupView.fromButton.isHidden = true
//        filterPopupView.toButton.isHidden = true
//        viewHeightConstraint?.constant = 150
//    }
//    
//    @objc func doneButtonTapped() {
//        filterPopupView.isHidden = true
//
//        let selectedSegmentIndex = filterSegment.selectedSegmentIndex
//
//        switch selectedSegmentIndex {
//        case 0:
//            didApplyFilter(filterType: .week)
//        case 1:
//            didApplyFilter(filterType: .month)
//        case 2:
//            if let startDate = filterPopupView.startDate, let endDate = filterPopupView.endDate {
//                didApplyFilter(filterType: .custom(startDate: startDate, endDate: endDate))
//            } else {
//                print("Invalid start or end date")
//            }
//        default:
//            break
//        }
//    }
//    
//    @objc func filterChanged(_ sender: UISegmentedControl) {
//        switch sender.selectedSegmentIndex {
//        case 0:
//            filteredDates = filterData(by: .week)
//            filterPopupView.datePicker.isHidden = true
//            filterPopupView.fromButton.isHidden = true
//            filterPopupView.toButton.isHidden = true
//            viewHeightConstraint?.constant = 150
//        case 1:
//            filteredDates = filterData(by: .month)
//            filterPopupView.datePicker.isHidden = true
//            filterPopupView.fromButton.isHidden = true
//            filterPopupView.toButton.isHidden = true
//            viewHeightConstraint?.constant = 150
//        case 2:
//            showCustomFilterPopup()
//            filterPopupView.fromButton.isHidden = false
//            filterPopupView.toButton.isHidden = false
//        default:
//            break
//        }
//    }
//    
//    // Implement the delegate method
//    func deleteItem(at index: Int) {
//        let alertController = UIAlertController(title: "Delete Project", message: "Are You sure you want to delete?", preferredStyle: .alert)
//        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
//        let deletAction = UIAlertAction(title: "Delete", style: .destructive){ [weak self] _ in
//            guard let self = self, index < self.totalArea.count else { return }
//            print("\(index) + here")
//            self.totalArea.remove(at: index)
//            // ... rest of the deletion code
//        }
//        alertController.addAction(cancelAction)
//        alertController.addAction(deletAction)
//        self.present(alertController, animated: false, completion: nil)
//    }
//    
//    @objc func SavedScreen(_ sender: UITapGestureRecognizer) {
//        guard let tappedView = sender.view else { return }
//        print(tappedView.tag)
//        let tappedIndex = tappedView.tag
//           guard tappedIndex < totalArea.count else {
//               print("Error: Tapped index \(tappedIndex) is out of bounds")
//               return
//           }
//           
//           tempIndex = tappedIndex
//        print("Tapped project index: \(tempIndex ?? 0)")
//        let nav = Pending_Project_Detail()
//        nav.modalPresentationStyle = .fullScreen
//        self.present(nav, animated: false, completion: nil)
//    }
//    
//    func showCustomFilterPopup() {
//        filterPopupView.constraints.forEach { constraint in
//            if constraint.firstAttribute == .height {
//                constraint.constant = 430
//            }
//        }
//        filterPopupView.datePicker.isHidden = false
//        filterPopupView.isHidden = false
//    }
//    
//    func setupUI() {
//        
//        doneButton.setTitle("Done", for: .normal)
//        doneButton.addTarget(self, action: #selector(doneButtonTapped), for: .touchUpInside)
//        doneButton.translatesAutoresizingMaskIntoConstraints = false
//        filterPopupView.addSubview(doneButton)
//        doneButton.setTitle("Done", for: .normal)
//        
//        NSLayoutConstraint.activate([            doneButton.centerXAnchor.constraint(equalTo: filterPopupView.centerXAnchor),
//            doneButton.bottomAnchor.constraint(equalTo: filterPopupView.bottomAnchor, constant: -10)
//        ])
//        
//        filterIcon.setImage(UIImage(systemName: "slider.horizontal.3"), for: .normal)
//        filterIcon.addTarget(self, action: #selector(showFilterPopup), for: .touchUpInside)
//        filterIcon.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(filterIcon)
//        
//        NSLayoutConstraint.activate([
//            filterIcon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
//            filterIcon.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
//        ])
//
//        viewHeightConstraint = filterPopupView.heightAnchor.constraint(equalToConstant: 150)
//        viewHeightConstraint?.isActive = true
//        
//        filterPopupView.backgroundColor = .white
//        filterPopupView.layer.cornerRadius = 10
//        filterPopupView.translatesAutoresizingMaskIntoConstraints = false
//        filterPopupView.isHidden = true
//        view.addSubview(filterPopupView)
//
//        NSLayoutConstraint.activate([
//            filterPopupView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            filterPopupView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
//            filterPopupView.widthAnchor.constraint(equalToConstant: 280),
//            filterPopupView.heightAnchor.constraint(equalToConstant: 150)
//        ])
//
//        filterSegment.selectedSegmentIndex = 0
//        filterSegment.addTarget(self, action: #selector(filterChanged(_:)), for: .valueChanged)
//        filterSegment.translatesAutoresizingMaskIntoConstraints = false
//        filterPopupView.addSubview(filterSegment)
//
//        NSLayoutConstraint.activate([
//            filterSegment.centerXAnchor.constraint(equalTo: filterPopupView.centerXAnchor),
//            filterSegment.centerYAnchor.constraint(equalTo: filterPopupView.topAnchor, constant: 30),
//            filterSegment.heightAnchor.constraint(equalToConstant: 50),
//            filterSegment.widthAnchor.constraint(equalToConstant: 280)
//        ])
//    }
//
//    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
//        if let tappedView = touch.view {
//            print("Tapped View: \(tappedView)")
//            if tappedView.isDescendant(of: filterPopupView.datePicker) {
//                print("Date Picker tapped, returning false")
//                return false
//            }
//        }
//        return true
//    }
//
//    func filterData(by filterType: DateFilterType) -> [Date] {
//        let calendar = Calendar.current
//        let now = Date()
//        var startDate: Date?
//        var endDate: Date?
//
//        switch filterType {
//        case .week:
//            startDate = calendar.date(byAdding: .day, value: -7, to: now)
//            endDate = now
//        case .month:
//            startDate = calendar.date(byAdding: .month, value: -1, to: now)
//            endDate = now
//        case .custom(let customStartDate, let customEndDate):
//            startDate = customStartDate
//            endDate = customEndDate
//        }
//
//        guard let startDate = startDate, let endDate = endDate else {
//            return []
//        }
//
//        return startdate.filter { projectDate in
//            return projectDate >= startDate && projectDate <= endDate
//        }
//    }
//    
//    func updateUIWithFilteredData() {
//        let viewContainer = view.subviews.compactMap { $0 as? SavedProjectContainerView }.first
//        let ScrollView = viewContainer?.subviews.compactMap { $0 as? UIScrollView }.first
//        ScrollView?.subviews.forEach { $0.removeFromSuperview() }
//
//        let totalArea = UserDefaults.standard.array(forKey: "Total_Area") as? [Double] ?? []
//
//        let filteredArea: [Double] = filteredDates.compactMap { date in
//            if let index = startdate.firstIndex(of: date), index < totalArea.count {
//                return totalArea[index]
//            }
//            return nil
//        }
//        if !filteredArea.isEmpty {
//            for (index, _) in filteredArea.enumerated() {
//                let customerName = index < CustomerName.count ? CustomerName[index] : "Unknown"
//                let phoneNumber = index < CustomerPhoneNumer.count ? CustomerPhoneNumer[index] : "N/A"
//                let PlaceName = index < CustomerAddress.count ? CustomerAddress[index] : "Unknown"
//                let projectLabel1 = viewContainer!.createProjectLabel(
//                    CustomerName: customerName,
//                    phone: phoneNumber,
//                    CustomerAddress: PlaceName,
//                    index: index
//                )
//                projectLabel1.tag = index
//                ScrollView?.addSubview(projectLabel1)
//                
//                NSLayoutConstraint.activate([
//                    projectLabel1.centerXAnchor.constraint(equalTo: ScrollView!.centerXAnchor),
//                    projectLabel1.centerYAnchor.constraint(equalTo: ScrollView!.centerYAnchor, constant: CGFloat(-300 + (index * 130)))
//                ])
//                
//                let tapGesture1 = UITapGestureRecognizer(target: self, action: #selector(SavedScreen(_:)))
//                projectLabel1.addGestureRecognizer(tapGesture1)
//            }
//            
//            if let lastSubview = ScrollView?.subviews.last {
//                lastSubview.bottomAnchor.constraint(equalTo: ScrollView!.bottomAnchor, constant: -80).isActive = true
//            }
//        }
//        else {
//                let alert = UIAlertController(title: "Not Found!", message: "No data found", preferredStyle: .alert)
//                alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { [weak self] (_) in
//                    self?.refreshScreen()
//                }))
//                self.present(alert, animated: true, completion: nil)
//            }
//        }
//        func refreshScreen(){
//            view.subviews.forEach { $0.removeFromSuperview() }
//            viewDidLoad()
//        }
//    func didApplyFilter(filterType: DateFilterType) {
//        filteredDates = filterData(by: filterType)
//        updateUIWithFilteredData()
//        filterPopupView.isHidden = true
//    }
//    func showDatePicker() {
//        let startDatePicker = UIDatePicker()
//        startDatePicker.datePickerMode = .date
//        startDatePicker.preferredDatePickerStyle = .inline
//        startDatePicker.translatesAutoresizingMaskIntoConstraints = false
//
//        let endDatePicker = UIDatePicker()
//        endDatePicker.datePickerMode = .date
//        endDatePicker.preferredDatePickerStyle = .inline
//        endDatePicker.translatesAutoresizingMaskIntoConstraints = false
//
//        let alert = UIAlertController(title: "Select Date Range", message: "\n\n\n\n\n\n\n\n\n", preferredStyle: .alert)
//
//        alert.view.addSubview(startDatePicker)
//        alert.view.addSubview(endDatePicker)
//
//        NSLayoutConstraint.activate([
//            startDatePicker.topAnchor.constraint(equalTo: alert.view.topAnchor, constant: 50),
//            startDatePicker.leadingAnchor.constraint(equalTo: alert.view.leadingAnchor, constant: 20),
//            startDatePicker.trailingAnchor.constraint(equalTo: alert.view.trailingAnchor, constant: -20),
//            
//            endDatePicker.topAnchor.constraint(equalTo: startDatePicker.bottomAnchor, constant: 20),
//            endDatePicker.leadingAnchor.constraint(equalTo: alert.view.leadingAnchor, constant: 20),
//            endDatePicker.trailingAnchor.constraint(equalTo: alert.view.trailingAnchor, constant: -20)
//        ])
//
//        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { _ in
//            let startDate = startDatePicker.date
//            let endDate = endDatePicker.date
//            self.filteredDates = self.filterData(by: .custom(startDate: startDate, endDate: endDate))
//        }))
//
//        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
//
//        present(alert, animated: true, completion: nil)
//    }
//}
//
//extension String {
//    func toDate(withFormat format: String = "MM/dd/yyyy") -> Date? {
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = format
//        return dateFormatter.date(from: self)
//    }
//}
//#Preview{
//    PendingProjectViewController()
//}



import UIKit

var tempIndex: Int?

class PendingProjectViewController: UIViewController, UIGestureRecognizerDelegate{
    
    enum DateFilterType {
        case week
        case month
        case custom(startDate: Date, endDate: Date)
    }
    let doneButton = UIButton(type: .system)
    var viewHeightConstraint: NSLayoutConstraint?
    
    var totalArea = UserDefaults.standard.array(forKey: "Total_Area") as? [Double] ?? []
    var totalPrice = UserDefaults.standard.array(forKey: "TotalPrice") as? [Double] ?? []
    var CustomerArea = UserDefaults.standard.array(forKey: "Area") as? [String] ?? []
    var ceilingCategory = UserDefaults.standard.array(forKey: "CeilingCategory") as? [String] ?? []
    var hookCategory = UserDefaults.standard.array(forKey: "HookCategory") as? [String] ?? []
    var bindingCategory = UserDefaults.standard.array(forKey: "BindingCategory") as? [String] ?? []
    var CustomerName = UserDefaults.standard.array(forKey: "Name") as? [String] ?? []
    var startdate = UserDefaults.standard.array(forKey: "StartDates") as? [Date] ?? []
    var CustomerPhoneNumer = UserDefaults.standard.array(forKey: "PhoneNumber") as? [String] ?? []
    var CustomerAddress = UserDefaults.standard.array(forKey: "Address") as? [String] ?? []
    var filteredDates: [Date] = []
    let filterIcon = UIButton(type: .system)
    let filterPopupView = FilterPopupView() // Your popup view
    let filterSegment = UISegmentedControl(items: ["Last 7 Days", "Last 30 Days"])

    class SavedProjectContainerView: UIView {
        
        let scrollView = UIScrollView()
        let contentView = UIView()
        
        weak var delegate: PendingProjectViewController?
        override init(frame: CGRect) {
            super.init(frame: frame)
            setupView()
        }
        required init?(coder: NSCoder) {
            super.init(coder: coder)
            setupView()
        }
        private func setupView() {
            self.backgroundColor = .SavedProjectContainer
            self.layer.masksToBounds = true
        }
        func Heading(ProjectCustomerName: String) -> UIView {
            let containerView = UIView()
            containerView.layer.cornerRadius = 15
            containerView.backgroundColor = .white
            containerView.translatesAutoresizingMaskIntoConstraints = false
            let headtext = UILabel()
            headtext.text = "Current Orders"
            headtext.textColor = .black
            headtext.font = UIFont.systemFont(ofSize: 20, weight: .bold)
            headtext.textAlignment = .center
            headtext.translatesAutoresizingMaskIntoConstraints = false
            containerView.addSubview(headtext)
            NSLayoutConstraint.activate([
                headtext.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
                headtext.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
                containerView.heightAnchor.constraint(equalToConstant: 55),
                containerView.widthAnchor.constraint(equalToConstant: 180),
//                contentView.topAnchor(eq Germany casa I tap Lavandia talk yeah yeah affecting)
            ])
            return containerView
        }
        //                containerView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 55/812),
        //                containerView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 180/375)
        func Blank_Screen() -> UIView {
            
            let MessageView = UIView()
            MessageView.layer.cornerRadius = 20
            MessageView.translatesAutoresizingMaskIntoConstraints = false
            MessageView.backgroundColor = .systemGray6
            let Msglabel = UILabel()
            Msglabel.text = " There is no Current Order"
            Msglabel.textColor = .black
            Msglabel.font = UIFont.systemFont(ofSize: 23, weight: .semibold)
            Msglabel.textAlignment = .center
            Msglabel.translatesAutoresizingMaskIntoConstraints = false
            MessageView.addSubview(Msglabel)
            NSLayoutConstraint.activate([
                Msglabel.centerXAnchor.constraint(equalTo: MessageView.centerXAnchor),
                Msglabel.centerYAnchor.constraint(equalTo: MessageView.centerYAnchor),
                Msglabel.leadingAnchor.constraint(equalTo: MessageView.leadingAnchor, constant: 16),
                Msglabel.trailingAnchor.constraint(equalTo: MessageView.trailingAnchor, constant: -16)
            ])
            return MessageView
        }
        
        func createProjectLabel(CustomerName: String, phone: String, CustomerAddress: String, index: Int) -> UIView {
            let containerView = UIView()
            containerView.layer.cornerRadius = 20
            containerView.translatesAutoresizingMaskIntoConstraints = false
            
            // Stack view for labels
            let stackView = UIStackView()
            stackView.axis = .vertical
            stackView.spacing = 4
            stackView.translatesAutoresizingMaskIntoConstraints = false
            
            // CustomerName Label
            let CustomerNameLabel = UILabel()
            CustomerNameLabel.text = "Customer Name:  \(CustomerName)"
            CustomerNameLabel.textColor = .black
            CustomerNameLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
            
            // Phone Label
            let phoneLabel = UILabel()
            phoneLabel.text = "📞 : \(phone)"
            phoneLabel.textColor = .darkGray
            phoneLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
            
            // Place CustomerName Label
            let placeLabel = UILabel()
            placeLabel.text = "📍 Location: \(CustomerAddress)"
            placeLabel.textColor = .darkGray
            placeLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
            
            stackView.addArrangedSubview(CustomerNameLabel)
            stackView.addArrangedSubview(phoneLabel)
            stackView.addArrangedSubview(placeLabel)
            
            // Trash icon
            let trashImageView = UIImageView(image: UIImage(systemName: "trash"))
            trashImageView.tintColor = .black
            trashImageView.isUserInteractionEnabled = true
            trashImageView.translatesAutoresizingMaskIntoConstraints = false
            trashImageView.contentMode = .scaleAspectFit
            trashImageView.tag = index
            
            containerView.addSubview(stackView)
            containerView.addSubview(trashImageView)
            containerView.backgroundColor = .systemGray6
            
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(deleteTapped(_:)))
            trashImageView.addGestureRecognizer(tapGesture)
            
            NSLayoutConstraint.activate([
                stackView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
                stackView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
                stackView.trailingAnchor.constraint(equalTo: trashImageView.leadingAnchor, constant: -10),
                
                trashImageView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
                trashImageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
                trashImageView.widthAnchor.constraint(equalToConstant: 24),
                trashImageView.heightAnchor.constraint(equalToConstant: 24),
                
                containerView.heightAnchor.constraint(equalToConstant: 100),
                containerView.widthAnchor.constraint(equalToConstant: 370)
            ])
            
            return containerView
        }

        @objc func deleteTapped(_ sender: UITapGestureRecognizer) {
                guard let trashImageView = sender.view as? UIImageView else { return }
            let indexToDelete = trashImageView.tag
            print(trashImageView.tag)
                delegate?.deleteItem(at: indexToDelete)
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Pending Task"
        let logoImageView = UIImageView()
        logoImageView.image = UIImage(named: "Logo")
        logoImageView.contentMode = .scaleAspectFit
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(logoImageView)
        
        
        NSLayoutConstraint.activate([
            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -20),
            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor), //constant: 140),
            logoImageView.widthAnchor.constraint(equalToConstant: 100),
            logoImageView.heightAnchor.constraint(equalToConstant: 100)
        ])
        
        let backButton = UIButton(type: .system)
        backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        backButton.configuration = UIButton.Configuration.plain()
        backButton.configuration?.imagePlacement = .leading
        backButton.configuration?.baseForegroundColor = .black
        
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        backButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backButton)
        
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 15),
            backButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 10)
        ])
        let viewContainer = SavedProjectContainerView()
        viewContainer.delegate = self
        viewContainer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(viewContainer)
        NSLayoutConstraint.activate([
            viewContainer.leftAnchor.constraint(equalTo: view.leftAnchor),
            viewContainer.rightAnchor.constraint(equalTo: view.rightAnchor),
            viewContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            viewContainer.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.857)
        ])
        let pageCustomerName = viewContainer.Heading(ProjectCustomerName: "Pending Task")
        view.addSubview(pageCustomerName)
        
        NSLayoutConstraint.activate([
            pageCustomerName.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: -94),
            pageCustomerName.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -263)
        ])

        setupTapGesture()
        
        let ScrollView = UIScrollView()
        viewContainer.addSubview(ScrollView)
        ScrollView.translatesAutoresizingMaskIntoConstraints = false
        ScrollView.alwaysBounceVertical = true
        NSLayoutConstraint.activate([
            ScrollView.topAnchor.constraint(equalTo: pageCustomerName.bottomAnchor, constant: 0),
            ScrollView.leftAnchor.constraint(equalTo: viewContainer.leftAnchor),
            ScrollView.rightAnchor.constraint(equalTo: viewContainer.rightAnchor),
            ScrollView.bottomAnchor.constraint(equalTo: viewContainer.bottomAnchor),
            ScrollView.heightAnchor.constraint(equalTo: viewContainer.heightAnchor)
        ])
        let totalArea = UserDefaults.standard.array(forKey: "Total_Area") as? [Double] ?? []
        if !totalArea.isEmpty {
            for (index, _) in totalArea.enumerated() {
                let customerName = index < CustomerName.count ? CustomerName[index] : "Unknown"
                let phoneNumber = index < CustomerPhoneNumer.count ? CustomerPhoneNumer[index] : "N/A"
                let PlaceName = index < CustomerAddress.count ? CustomerAddress[index] : "Unknown"
                let projectLabel = viewContainer.createProjectLabel(
                    CustomerName: customerName,
                    phone: phoneNumber,
                    CustomerAddress: PlaceName,
                    index: index
                )
                projectLabel.tag = index
                ScrollView.addSubview(projectLabel)
                
                NSLayoutConstraint.activate([
                    projectLabel.centerXAnchor.constraint(equalTo: ScrollView.centerXAnchor),
                    projectLabel.topAnchor.constraint(equalTo: ScrollView.topAnchor, constant: CGFloat(20 + (index * 110)))
                ])
                
                let tapGesture = UITapGestureRecognizer(target: self, action: #selector(SavedScreen(_:)))
                projectLabel.addGestureRecognizer(tapGesture)
            }
            
            if let lastSubview = ScrollView.subviews.last {
                lastSubview.bottomAnchor.constraint(equalTo: ScrollView.bottomAnchor, constant: -20).isActive = true
            }
        }
        else{
            let ShowMsg = viewContainer.Blank_Screen()
            view.addSubview(ShowMsg)
            NSLayoutConstraint.activate([
                ShowMsg.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                ShowMsg.centerYAnchor.constraint(equalTo: view.centerYAnchor),
                ShowMsg.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.85),
                ShowMsg.heightAnchor.constraint(equalToConstant: 70)
            ])
        }
        setupUI()
    }
    @objc func SavedScreen(_ sender: UITapGestureRecognizer) {
        guard let tappedView = sender.view else { return }
        print(tappedView.tag)
        let tappedIndex = tappedView.tag
           guard tappedIndex < totalArea.count else {
               print("Error: Tapped index \(tappedIndex) is out of bounds")
               return
           }
           
           tempIndex = tappedIndex
        print("Tapped project index: \(tempIndex ?? 0)")
        let nav = Pending_Project_Detail()
        nav.modalPresentationStyle = .fullScreen
        self.present(nav, animated: false, completion: nil)
    }
    
    func showCustomFilterPopup() {
        filterPopupView.constraints.forEach { constraint in
            if constraint.firstAttribute == .height {
                constraint.constant = 430
            }
        }
        filterPopupView.datePicker.isHidden = false
        filterPopupView.isHidden = false
    }
    
    func setupUI() {
        
        doneButton.setTitle("Done", for: .normal)
        doneButton.addTarget(self, action: #selector(doneButtonTapped), for: .touchUpInside)
        doneButton.translatesAutoresizingMaskIntoConstraints = false
        filterPopupView.addSubview(doneButton)
        doneButton.setTitle("Done", for: .normal)
        
        NSLayoutConstraint.activate([            doneButton.centerXAnchor.constraint(equalTo: filterPopupView.centerXAnchor),
            doneButton.bottomAnchor.constraint(equalTo: filterPopupView.bottomAnchor, constant: -10)
        ])
        
        filterIcon.setImage(UIImage(systemName: "slider.horizontal.3"), for: .normal)
        filterIcon.addTarget(self, action: #selector(showFilterPopup), for: .touchUpInside)
        filterIcon.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(filterIcon)
        
        NSLayoutConstraint.activate([
            filterIcon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            filterIcon.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])

        viewHeightConstraint = filterPopupView.heightAnchor.constraint(equalToConstant: 150)
        viewHeightConstraint?.isActive = true
        
        filterPopupView.backgroundColor = .white
        filterPopupView.layer.cornerRadius = 10
        filterPopupView.translatesAutoresizingMaskIntoConstraints = false
        filterPopupView.isHidden = true
        view.addSubview(filterPopupView)

        NSLayoutConstraint.activate([
            filterPopupView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            filterPopupView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            filterPopupView.widthAnchor.constraint(equalToConstant: 280),
            filterPopupView.heightAnchor.constraint(equalToConstant: 150)
        ])

        filterSegment.selectedSegmentIndex = 0
        filterSegment.addTarget(self, action: #selector(filterChanged(_:)), for: .valueChanged)
        filterSegment.translatesAutoresizingMaskIntoConstraints = false
        filterPopupView.addSubview(filterSegment)

        NSLayoutConstraint.activate([
            filterSegment.centerXAnchor.constraint(equalTo: filterPopupView.centerXAnchor),
            filterSegment.centerYAnchor.constraint(equalTo: filterPopupView.topAnchor, constant: 30),
            filterSegment.heightAnchor.constraint(equalToConstant: 50),
            filterSegment.widthAnchor.constraint(equalToConstant: 280)
        ])
    }

    @objc func showFilterPopup() {
        filterPopupView.isHidden = false
        filterSegment.selectedSegmentIndex = 0
        filterPopupView.datePicker.isHidden = true
        filterPopupView.fromButton.isHidden = true
        filterPopupView.toButton.isHidden = true
        viewHeightConstraint?.constant = 150
    }
    
    var isDatePickerActive = false
    
    func setupTapGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
        tapGesture.delegate = self
        view.addGestureRecognizer(tapGesture)
    }

    @objc func handleTap(_ gesture: UITapGestureRecognizer) {
        if !filterPopupView.frame.contains(gesture.location(in: view)) && !filterPopupView.isHidden {
            filterPopupView.isHidden = true
        }
    }

    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        if let tappedView = touch.view {
            print("Tapped View: \(tappedView)")
            if tappedView.isDescendant(of: filterPopupView.datePicker) {
                print("Date Picker tapped, returning false")
                return false
            }
        }
        return true
    }

    @objc func filterChanged(_ sender: UISegmentedControl) {
        
        switch sender.selectedSegmentIndex {
        case 0:
            filteredDates = filterData(by: .week)
            filterPopupView.datePicker.isHidden = true
            filterPopupView.fromButton.isHidden = true
            filterPopupView.toButton.isHidden = true
            viewHeightConstraint?.constant = 150
        case 1:
            filteredDates = filterData(by: .month)
            filterPopupView.datePicker.isHidden = true
            filterPopupView.fromButton.isHidden = true
            filterPopupView.toButton.isHidden = true
            viewHeightConstraint?.constant = 150
        case 2:
            showCustomFilterPopup()
            filterPopupView.fromButton.isHidden = false
            filterPopupView.toButton.isHidden = false
        default:
            break
        }
    }
    
    @objc func doneButtonTapped() {
        filterPopupView.isHidden = true

        let selectedSegmentIndex = filterSegment.selectedSegmentIndex

        switch selectedSegmentIndex {
        case 0:
            didApplyFilter(filterType: .week)
        case 1:
            didApplyFilter(filterType: .month)
        case 2:
            if let startDate = filterPopupView.startDate, let endDate = filterPopupView.endDate {
                didApplyFilter(filterType: .custom(startDate: startDate, endDate: endDate))
            } else {
                print("Invalid start or end date")
            }
        default:
            break
        }
    }

    func filterData(by filterType: DateFilterType) -> [Date] {
        let calendar = Calendar.current
        let now = Date()
        var startDate: Date?
        var endDate: Date?

        switch filterType {
        case .week:
            startDate = calendar.date(byAdding: .day, value: -7, to: now)
            endDate = now
        case .month:
            startDate = calendar.date(byAdding: .month, value: -1, to: now)
            endDate = now
        case .custom(let customStartDate, let customEndDate):
            startDate = customStartDate
            endDate = customEndDate
        }

        guard let startDate = startDate, let endDate = endDate else {
            return []
        }

        return startdate.filter { projectDate in
            return projectDate >= startDate && projectDate <= endDate
        }
    }
    
    func updateUIWithFilteredData() {
        let viewContainer = view.subviews.compactMap { $0 as? SavedProjectContainerView }.first
        let ScrollView = viewContainer?.subviews.compactMap { $0 as? UIScrollView }.first
        ScrollView?.subviews.forEach { $0.removeFromSuperview() }

        let totalArea = UserDefaults.standard.array(forKey: "Total_Area") as? [Double] ?? []

        let filteredArea: [Double] = filteredDates.compactMap { date in
            if let index = startdate.firstIndex(of: date), index < totalArea.count {
                return totalArea[index]
            }
            return nil
        }
        if !filteredArea.isEmpty {
            for (index, _) in filteredArea.enumerated() {
                let customerName = index < CustomerName.count ? CustomerName[index] : "Unknown"
                let phoneNumber = index < CustomerPhoneNumer.count ? CustomerPhoneNumer[index] : "N/A"
                let PlaceName = index < CustomerAddress.count ? CustomerAddress[index] : "Unknown"
                let projectLabel1 = viewContainer!.createProjectLabel(
                    CustomerName: customerName,
                    phone: phoneNumber,
                    CustomerAddress: PlaceName,
                    index: index
                )
                projectLabel1.tag = index
                ScrollView?.addSubview(projectLabel1)
                
                NSLayoutConstraint.activate([
                    projectLabel1.centerXAnchor.constraint(equalTo: ScrollView!.centerXAnchor),
                    projectLabel1.centerYAnchor.constraint(equalTo: ScrollView!.centerYAnchor, constant: CGFloat(-300 + (index * 130)))
                ])
                
                let tapGesture1 = UITapGestureRecognizer(target: self, action: #selector(SavedScreen(_:)))
                projectLabel1.addGestureRecognizer(tapGesture1)
            }
            
            if let lastSubview = ScrollView?.subviews.last {
                lastSubview.bottomAnchor.constraint(equalTo: ScrollView!.bottomAnchor, constant: -80).isActive = true
            }
        }
        else {
                let alert = UIAlertController(title: "Not Found!", message: "No data found", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { [weak self] (_) in
                    self?.refreshScreen()
                }))
                self.present(alert, animated: true, completion: nil)
            }
        }
        func refreshScreen(){
            view.subviews.forEach { $0.removeFromSuperview() }
            viewDidLoad()
        }
    func didApplyFilter(filterType: DateFilterType) {
        filteredDates = filterData(by: filterType)
        updateUIWithFilteredData()
        filterPopupView.isHidden = true
    }
    func showDatePicker() {
        let startDatePicker = UIDatePicker()
        startDatePicker.datePickerMode = .date
        startDatePicker.preferredDatePickerStyle = .inline
        startDatePicker.translatesAutoresizingMaskIntoConstraints = false

        let endDatePicker = UIDatePicker()
        endDatePicker.datePickerMode = .date
        endDatePicker.preferredDatePickerStyle = .inline
        endDatePicker.translatesAutoresizingMaskIntoConstraints = false

        let alert = UIAlertController(title: "Select Date Range", message: "\n\n\n\n\n\n\n\n\n", preferredStyle: .alert)

        alert.view.addSubview(startDatePicker)
        alert.view.addSubview(endDatePicker)

        NSLayoutConstraint.activate([
            startDatePicker.topAnchor.constraint(equalTo: alert.view.topAnchor, constant: 50),
            startDatePicker.leadingAnchor.constraint(equalTo: alert.view.leadingAnchor, constant: 20),
            startDatePicker.trailingAnchor.constraint(equalTo: alert.view.trailingAnchor, constant: -20),
            
            endDatePicker.topAnchor.constraint(equalTo: startDatePicker.bottomAnchor, constant: 20),
            endDatePicker.leadingAnchor.constraint(equalTo: alert.view.leadingAnchor, constant: 20),
            endDatePicker.trailingAnchor.constraint(equalTo: alert.view.trailingAnchor, constant: -20)
        ])

        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { _ in
            let startDate = startDatePicker.date
            let endDate = endDatePicker.date
            self.filteredDates = self.filterData(by: .custom(startDate: startDate, endDate: endDate))
        }))

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))

        present(alert, animated: true, completion: nil)
    }

    @objc func backButtonTapped() {
        let nav = HomePage()
        nav.modalPresentationStyle = .fullScreen
        self.present(nav, animated: false, completion: nil)
    }
    @objc func deleteItem(at index: Int){
        let alertController = UIAlertController(title: "Delete Project", message: "Are You sure you want to delete?", preferredStyle: .alert)
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        let deletAction = UIAlertAction(title: "Delete", style: .destructive){ [weak self] _ in
            guard let self = self, index < self.totalArea.count else { return }
            print("\(index) + here")
            self.totalArea.remove(at: index)
            Total_Area.remove(at: index)
            if index < self.totalPrice.count {
                self.totalPrice.remove(at: index)
                TotalPrice.remove(at: index)
            }
            if index < self.ceilingCategory.count {
                self.ceilingCategory.remove(at: index)
                selectedCeilingCategory.remove(at: index)
            }
            if index <  self.hookCategory.count {
                self.hookCategory.remove(at: index)
                selectedHookCategory.remove(at: index)
            }
            if index < self.bindingCategory.count {
                self.bindingCategory.remove(at: index)
                selectedBindingCategory.remove(at: index)
            }
            if index < self.startdate.count {
                self.startdate.remove(at: index)
                StartDates.remove(at: index)
            }
            if index <  self.CustomerPhoneNumer.count {
                self.CustomerPhoneNumer.remove(at: index)
                CustomerPhoneNumer.remove(at: index)
            }
            if index < self.CustomerArea.count {
                self.CustomerArea.remove(at: index)
                CustomerArea.remove(at: index)
            }
            if index < self.CustomerPhoneNumer.count {
                self.CustomerPhoneNumer.remove(at: index)
                CustomerPhoneNumer.remove(at: index)
            }
            if index < self.CustomerName.count {
                self.CustomerName.remove(at: index)
                CustomerName.remove(at: index)
            }
            saveSelection()
            
            view.subviews.forEach { $0.removeFromSuperview() }
            view.setNeedsLayout()
            view.layoutIfNeeded()
            viewDidLoad()
        }
        alertController.addAction(cancelAction)
        alertController.addAction(deletAction)
        self.present(alertController, animated: false, completion: nil)
    }

}
extension String {
    func toDate(withFormat format: String = "MM/dd/yyyy") -> Date? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        return dateFormatter.date(from: self)
    }
}
//#Preview{
//    PendingProjectViewController()
//}
