//import UIKit
//
//class HomePage: UIViewController {
//    
//    // MARK: - UI Components
//    
//    private lazy var gradientLayer: CAGradientLayer = {
//        let layer = CAGradientLayer()
//        layer.colors = [
//            UIColor(red: 0.95, green: 0.98, blue: 1.00, alpha: 1.00).cgColor, // Light blue
//            UIColor(red: 0.7, green: 0.85, blue: 0.9, alpha: 1.00).cgColor // Soft teal
//        ]
//        layer.locations = [0.0, 1.0]
//        return layer
//    }()
//    
//    private let scrollView: UIScrollView = {
//        let sv = UIScrollView()
//        sv.showsVerticalScrollIndicator = false
//        sv.translatesAutoresizingMaskIntoConstraints = false
//        return sv
//    }()
//    
//    private let contentView: UIView = {
//        let view = UIView()
//        view.translatesAutoresizingMaskIntoConstraints = false
//        return view
//    }()
//    
//    private let logoImageView: UIImageView = {
//        let iv = UIImageView()
//        iv.image = UIImage(named: "Logo")
//        iv.contentMode = .scaleAspectFit
//        iv.translatesAutoresizingMaskIntoConstraints = false
//        return iv
//    }()
//    
//    private let welcomeLabel: UILabel = {
//        let lbl = UILabel()
//        lbl.text = "Welcome to REALTOR CEILINGS"
//        lbl.textColor = UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 1.0) // Dark gray
//        lbl.font = UIFont(name: "Avenir-Bold", size: 26)
//        lbl.textAlignment = .center
//        lbl.translatesAutoresizingMaskIntoConstraints = false
//        return lbl
//    }()
//    
//    private let descriptionLabel: UILabel = {
//        let text = UILabel()
//        text.text = "Calculate Ceilings Area, and Estimation Price Based on Ceiling, Hook and Binding types."
//        text.font = UIFont(name: "Avenir-Medium", size: 18)
//        text.textColor = UIColor(red: 0.4, green: 0.4, blue: 0.4, alpha: 1.0) // Medium gray
//        text.textAlignment = .center
//        text.numberOfLines = 3
//        text.lineBreakMode = .byWordWrapping
//        text.translatesAutoresizingMaskIntoConstraints = false
//        return text
//    }()
//    
//    private lazy var imageSlider: UICollectionView = {
//        let layout = UICollectionViewFlowLayout()
//        layout.scrollDirection = .horizontal
//        layout.minimumLineSpacing = 0
//        
//        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
//        cv.delegate = self
//        cv.dataSource = self
//        cv.isPagingEnabled = true
//        cv.showsHorizontalScrollIndicator = false
//        cv.backgroundColor = .clear
//        cv.register(ImageSliderCell.self, forCellWithReuseIdentifier: "ImageSliderCell")
//        cv.layer.cornerRadius = 10
//        cv.layer.borderColor = UIColor.lightGray.cgColor
//        cv.layer.masksToBounds = true
//        cv.translatesAutoresizingMaskIntoConstraints = false
//        return cv
//    }()
//    
//    private let pageControl: UIPageControl = {
//        let pc = UIPageControl()
//        pc.currentPage = 0
//        pc.numberOfPages = 6
//        pc.currentPageIndicatorTintColor = UIColor(red: 0.9, green: 0.4, blue: 0.4, alpha: 1.0) // Coral
//        pc.pageIndicatorTintColor = .lightGray
//        pc.translatesAutoresizingMaskIntoConstraints = false
//        return pc
//    }()
//    
//    // Button Container
//    private let buttonsContainer: UIView = {
//        let view = UIView()
//        view.translatesAutoresizingMaskIntoConstraints = false
//        return view
//    }()
//    
//    // Four Buttons
//    private let addButton: UIButton = {
//        let button = UIButton(type: .system)
//        button.setTitle("Place'n Order", for: .normal)
//        button.setTitleColor(.white, for: .normal)
//        button.backgroundColor = UIColor(red: 0.2, green: 0.6, blue: 0.8, alpha: 1.0) // Vibrant blue
//        button.layer.cornerRadius = 18
//        button.titleLabel?.font = UIFont(name: "Avenir-Bold", size: 18)
//        button.translatesAutoresizingMaskIntoConstraints = false
//        button.layer.shadowColor = UIColor.black.cgColor
//        button.layer.shadowOpacity = 0.2
//        button.layer.shadowOffset = CGSize(width: 0, height: 2)
//        button.layer.shadowRadius = 4
//        return button
//    }()
//    
//    private let myButton: UIButton = {
//        let button = UIButton(type: .system)
//        button.setTitle("Current Orders", for: .normal)
//        button.setTitleColor(.white, for: .normal)
//        button.backgroundColor = UIColor(red: 0.3, green: 0.8, blue: 0.4, alpha: 1.0) // Soft green
//        button.layer.cornerRadius = 18
//        button.titleLabel?.font = UIFont(name: "Avenir-Bold", size: 18)
//        button.translatesAutoresizingMaskIntoConstraints = false
//        button.layer.shadowColor = UIColor.black.cgColor
//        button.layer.shadowOpacity = 0.2
//        button.layer.shadowOffset = CGSize(width: 0, height: 2)
//        button.layer.shadowRadius = 4
//        return button
//    }()
//    
//    private let completedButton: UIButton = {
//        let button = UIButton(type: .system)
//        button.setTitle("Closed Orders", for: .normal)
//        button.setTitleColor(.white, for: .normal)
//        button.backgroundColor = UIColor(red: 0.9, green: 0.5, blue: 0.3, alpha: 1.0) // Coral
//        button.layer.cornerRadius = 18
//        button.titleLabel?.font = UIFont(name: "Avenir-Bold", size: 18)
//        button.translatesAutoresizingMaskIntoConstraints = false
//        button.layer.shadowColor = UIColor.black.cgColor
//        button.layer.shadowOpacity = 0.2
//        button.layer.shadowOffset = CGSize(width: 0, height: 2)
//        button.layer.shadowRadius = 4
//        return button
//    }()
//    
//    private let fourthButton: UIButton = {
//        let button = UIButton(type: .system)
//        button.setTitle("See Plan's", for: .normal)
//        button.setTitleColor(.white, for: .normal)
//        button.backgroundColor = UIColor(red: 0.5, green: 0.4, blue: 0.8, alpha: 1.0) // Soft purple
//        button.layer.cornerRadius = 18
//        button.titleLabel?.font = UIFont(name: "Avenir-Bold", size: 18)
//        button.translatesAutoresizingMaskIntoConstraints = false
//        button.layer.shadowColor = UIColor.black.cgColor
//        button.layer.shadowOpacity = 0.2
//        button.layer.shadowOffset = CGSize(width: 0, height: 2)
//        button.layer.shadowRadius = 4
//        return button
//    }()
//    
//    private let sliderImages = [
//        UIImage(named: "Standard"),
//        UIImage(named: "Vaulted"),
//        UIImage(named: "Tray"),
//        UIImage(named: "Aluminum"),
//        UIImage(named: "Cathedral"),
//        UIImage(named: "Beam")
//    ]
//    
//    private var timer: Timer?
//    private var currentPage = 0
//    
//    // MARK: - Lifecycle
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        setupUI()
//        setupConstraints()
//        setupButtonActions()
//        startAutoSlide()
//    }
//    
//    override func viewDidLayoutSubviews() {
//        super.viewDidLayoutSubviews()
//        gradientLayer.frame = view.bounds
//    }
//    
//    override func viewWillAppear(_ animated: Bool) {
//        super.viewWillAppear(animated)
//        startAutoSlide()
//    }
//    
//    override func viewWillDisappear(_ animated: Bool) {
//        super.viewWillDisappear(animated)
//        stopAutoSlide()
//    }
//    
//    // MARK: - Setup
//    
//    private func setupUI() {
//        // Gradient Background
//        view.layer.insertSublayer(gradientLayer, at: 0)
//        
//        // Add scroll view for content
//        view.addSubview(scrollView)
//        scrollView.addSubview(contentView)
//        
//        // Add all components to content view
//        contentView.addSubview(logoImageView)
//        contentView.addSubview(welcomeLabel)
//        contentView.addSubview(descriptionLabel)
//        contentView.addSubview(imageSlider)
//        contentView.addSubview(pageControl)
//        contentView.addSubview(buttonsContainer)
//        
//        // Add buttons to container
//        buttonsContainer.addSubview(addButton)
//        buttonsContainer.addSubview(myButton)
//        buttonsContainer.addSubview(completedButton)
//        buttonsContainer.addSubview(fourthButton)
//    }
//    
//    private func setupConstraints() {
//        NSLayoutConstraint.activate([
//            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
//            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
//            
//            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
//            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
//            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
//            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
//            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
//            
//            logoImageView.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: -35),
//            logoImageView.widthAnchor.constraint(equalToConstant: 70),
//            logoImageView.heightAnchor.constraint(equalToConstant: 70),
//            logoImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 25),
//            
//            welcomeLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 25),
//            welcomeLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            welcomeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            
//            descriptionLabel.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 25),
//            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
//            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
//            
//            imageSlider.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 50),
//            imageSlider.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            imageSlider.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            imageSlider.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.3),
//            
//            pageControl.topAnchor.constraint(equalTo: imageSlider.bottomAnchor, constant: 10),
//            pageControl.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
//            pageControl.heightAnchor.constraint(equalToConstant: 30),
//            
//            buttonsContainer.topAnchor.constraint(equalTo: pageControl.bottomAnchor, constant: 30),
//            buttonsContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            buttonsContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            buttonsContainer.heightAnchor.constraint(equalToConstant: 160),
//            buttonsContainer.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30),
//            
//            // First row
//            addButton.topAnchor.constraint(equalTo: buttonsContainer.topAnchor, constant: 15),
//            addButton.leadingAnchor.constraint(equalTo: buttonsContainer.leadingAnchor),
//            addButton.widthAnchor.constraint(equalTo: buttonsContainer.widthAnchor, multiplier: 0.48),
//            addButton.heightAnchor.constraint(equalToConstant: 70),
//            
//            myButton.topAnchor.constraint(equalTo: buttonsContainer.topAnchor, constant: 15),
//            myButton.trailingAnchor.constraint(equalTo: buttonsContainer.trailingAnchor),
//            myButton.widthAnchor.constraint(equalTo: buttonsContainer.widthAnchor, multiplier: 0.48),
//            myButton.heightAnchor.constraint(equalToConstant: 70),
//            
//            // Second row
//            completedButton.topAnchor.constraint(equalTo: addButton.bottomAnchor, constant: 20),
//            completedButton.leadingAnchor.constraint(equalTo: buttonsContainer.leadingAnchor),
//            completedButton.widthAnchor.constraint(equalTo: buttonsContainer.widthAnchor, multiplier: 0.48),
//            completedButton.heightAnchor.constraint(equalToConstant: 70),
//            
//            fourthButton.topAnchor.constraint(equalTo: myButton.bottomAnchor, constant: 20),
//            fourthButton.trailingAnchor.constraint(equalTo: buttonsContainer.trailingAnchor),
//            fourthButton.widthAnchor.constraint(equalTo: buttonsContainer.widthAnchor, multiplier: 0.48),
//            fourthButton.heightAnchor.constraint(equalToConstant: 70)
//        ])
//    }
//    
//    private func setupButtonActions() {
//        addButton.addTarget(self, action: #selector(addButtonTapped), for: .touchUpInside)
//        myButton.addTarget(self, action: #selector(savedButtonTapped), for: .touchUpInside)
//        completedButton.addTarget(self, action: #selector(completedButtonTapped), for: .touchUpInside)
//        fourthButton.addTarget(self, action: #selector(fourthButtonTapped), for: .touchUpInside)
//    }
//    
//    private func startAutoSlide() {
//        timer = Timer.scheduledTimer(timeInterval: 3.0, target: self, selector: #selector(autoSlideImages), userInfo: nil, repeats: true)
//    }
//    
//    private func stopAutoSlide() {
//        timer?.invalidate()
//        timer = nil
//    }
//    
//    @objc private func autoSlideImages() {
//        currentPage += 1
//        if currentPage >= sliderImages.count {
//            currentPage = 0
//        }
//        
//        let indexPath = IndexPath(item: currentPage, section: 0)
//        imageSlider.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
//        pageControl.currentPage = currentPage
//    }
//    
//    // MARK: - Button Actions
//    
//    @objc private func addButtonTapped() {
//        let nav = AddNew()
//        nav.modalPresentationStyle = .fullScreen
//        present(nav, animated: true)
//    }
//    
//    @objc private func savedButtonTapped() {
//        let nav = PendingProjectViewController()
//        nav.modalPresentationStyle = .fullScreen
//        present(nav, animated: true)
//    }
//    
//    @objc private func completedButtonTapped() {
//        let nav = CompletedProjectViewController()
//        nav.modalPresentationStyle = .fullScreen
//        present(nav, animated: true)
//    }
//    
//    @objc private func fourthButtonTapped() {
//        let plansVC = PlansViewController()
//        
//        if let navController = self.navigationController {
//            navController.pushViewController(plansVC, animated: true)
//        } else {
//            // Fallback: present modally if no navigation controller exists
//            plansVC.modalPresentationStyle = .fullScreen
//            self.present(plansVC, animated: true)
//        }
//    }
//}
//
//// MARK: - CollectionView Delegate & DataSource
//
//extension HomePage: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return sliderImages.count
//    }
//    
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageSliderCell", for: indexPath) as! ImageSliderCell
//        cell.imageView.image = sliderImages[indexPath.item]
//        return cell
//    }
//    
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//        return CGSize(width: collectionView.frame.width, height: collectionView.frame.height)
//    }
//    
//    func scrollViewDidScroll(_ scrollView: UIScrollView) {
//        let pageIndex = round(scrollView.contentOffset.x / view.frame.width)
//        currentPage = Int(pageIndex)
//        pageControl.currentPage = currentPage
//    }
//    
//    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
//        stopAutoSlide()
//    }
//    
//    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
//        startAutoSlide()
//    }
//}
//
//// MARK: - Image Slider Cell
//
//class ImageSliderCell: UICollectionViewCell {
//    let imageView: UIImageView = {
//        let iv = UIImageView()
//        iv.contentMode = .scaleAspectFill
//        iv.clipsToBounds = true
//        iv.translatesAutoresizingMaskIntoConstraints = false
//        return iv
//    }()
//    
//    override init(frame: CGRect) {
//        super.init(frame: frame)
//        setupCell()
//    }
//    
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//    
//    private func setupCell() {
//        addSubview(imageView)
//        NSLayoutConstraint.activate([
//            imageView.topAnchor.constraint(equalTo: topAnchor),
//            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
//            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
//            imageView.bottomAnchor.constraint(equalTo: bottomAnchor)
//        ])
//    }
//}
//import UIKit
//
//class HomePage: UIViewController {
//    
//    // MARK: - UI Components
//    
//    private lazy var gradientLayer: CAGradientLayer = {
//        let layer = CAGradientLayer()
//        layer.colors = [
//            UIColor(red: 0.95, green: 0.98, blue: 1.00, alpha: 1.00).cgColor,
//            UIColor(red: 0.7, green: 0.85, blue: 0.9, alpha: 1.00).cgColor
//        ]
//        layer.locations = [0.0, 1.0]
//        return layer
//    }()
//    
//    private let scrollView: UIScrollView = {
//        let sv = UIScrollView()
//        sv.showsVerticalScrollIndicator = false
//        sv.translatesAutoresizingMaskIntoConstraints = false
//        return sv
//    }()
//    
//    private let contentView: UIView = {
//        let view = UIView()
//        view.translatesAutoresizingMaskIntoConstraints = false
//        return view
//    }()
//    
//    private let logoImageView: UIImageView = {
//        let iv = UIImageView()
//        iv.image = UIImage(named: "Logo")
//        iv.contentMode = .scaleAspectFit
//        iv.translatesAutoresizingMaskIntoConstraints = false
//        return iv
//    }()
//    
//    private let welcomeLabel: UILabel = {
//        let lbl = UILabel()
//        lbl.text = "Welcome to REALTOR CEILINGS"
//        lbl.textColor = UIColor.label
//        lbl.adjustsFontForContentSizeCategory = true
//        lbl.textAlignment = .center
//        lbl.numberOfLines = 0
//        lbl.translatesAutoresizingMaskIntoConstraints = false
//        return lbl
//    }()
//    
//    private let descriptionLabel: UILabel = {
//        let text = UILabel()
//        text.text = "Calculate Ceilings Area, and Estimation Price Based on Ceiling, Hook and Binding types."
//        text.adjustsFontForContentSizeCategory = true
//        text.textColor = UIColor.secondaryLabel
//        text.textAlignment = .center
//        text.numberOfLines = 0
//        text.lineBreakMode = .byWordWrapping
//        text.translatesAutoresizingMaskIntoConstraints = false
//        return text
//    }()
//    
//    private lazy var imageSlider: UICollectionView = {
//        let layout = UICollectionViewFlowLayout()
//        layout.scrollDirection = .horizontal
//        layout.minimumLineSpacing = 0
//        
//        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
//        cv.delegate = self
//        cv.dataSource = self
//        cv.isPagingEnabled = true
//        cv.showsHorizontalScrollIndicator = false
//        cv.backgroundColor = .clear
//        cv.register(ImageSliderCell.self, forCellWithReuseIdentifier: "ImageSliderCell")
//        cv.layer.cornerRadius = 10
//        cv.layer.masksToBounds = true
//        cv.translatesAutoresizingMaskIntoConstraints = false
//        return cv
//    }()
//    
//    private let pageControl: UIPageControl = {
//        let pc = UIPageControl()
//        pc.currentPage = 0
//        pc.numberOfPages = 6
//        pc.currentPageIndicatorTintColor = .systemRed
//        pc.pageIndicatorTintColor = .lightGray
//        pc.translatesAutoresizingMaskIntoConstraints = false
//        return pc
//    }()
//    
//    // ✅ StackView for Buttons
//    private lazy var buttonStack: UIStackView = {
//        let stack = UIStackView(arrangedSubviews: [row1Stack, row2Stack])
//        stack.axis = .vertical
//        stack.spacing = 20
//        stack.distribution = .fillEqually
//        stack.translatesAutoresizingMaskIntoConstraints = false
//        return stack
//    }()
//    
//    private lazy var row1Stack: UIStackView = {
//        let stack = UIStackView(arrangedSubviews: [addButton, myButton])
//        stack.axis = .horizontal
//        stack.spacing = 16
//        stack.distribution = .fillEqually
//        return stack
//    }()
//    
//    private lazy var row2Stack: UIStackView = {
//        let stack = UIStackView(arrangedSubviews: [completedButton, fourthButton])
//        stack.axis = .horizontal
//        stack.spacing = 16
//        stack.distribution = .fillEqually
//        return stack
//    }()
//    
//    // Buttons
//    private let addButton = HomePage.makeButton(title: "Place'n Order", color: .systemBlue)
//    private let myButton = HomePage.makeButton(title: "Current Orders", color: .systemGreen)
//    private let completedButton = HomePage.makeButton(title: "Closed Orders", color: .systemOrange)
//    private let fourthButton = HomePage.makeButton(title: "See Plan's", color: .systemPurple)
//    
//    private let sliderImages = [
//        UIImage(named: "Standard"),
//        UIImage(named: "Vaulted"),
//        UIImage(named: "Tray"),
//        UIImage(named: "Aluminum"),
//        UIImage(named: "Cathedral"),
//        UIImage(named: "Beam")
//    ]
//    
//    private var timer: Timer?
//    private var currentPage = 0
//    
//    // MARK: - Lifecycle
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        setupUI()
//        setupConstraints()
//        setupButtonActions()
//        setupAdaptiveLayout() // apply once at launch
//        startAutoSlide()
//    }
//    
//    override func viewDidLayoutSubviews() {
//        super.viewDidLayoutSubviews()
//        gradientLayer.frame = view.bounds
//    }
//    
//    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
//        super.traitCollectionDidChange(previousTraitCollection)
//        setupAdaptiveLayout()
//    }
//    
//    // MARK: - Setup
//    
//    private func setupUI() {
//        view.layer.insertSublayer(gradientLayer, at: 0)
//        
//        view.addSubview(scrollView)
//        scrollView.addSubview(contentView)
//        
//        contentView.addSubview(logoImageView)
//        contentView.addSubview(welcomeLabel)
//        contentView.addSubview(descriptionLabel)
//        contentView.addSubview(imageSlider)
//        contentView.addSubview(pageControl)
//        contentView.addSubview(buttonStack)
//    }
//    
//    private func setupConstraints() {
//        NSLayoutConstraint.activate([
//            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
//            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
//            
//            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
//            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
//            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
//            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
//            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
//            
//            logoImageView.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: 20),
//            logoImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
//            
//            welcomeLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 20),
//            welcomeLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            welcomeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            
//            descriptionLabel.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 16),
//            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
//            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
//            
//            imageSlider.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 30),
//            imageSlider.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            imageSlider.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            
//            pageControl.topAnchor.constraint(equalTo: imageSlider.bottomAnchor, constant: 10),
//            pageControl.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
//            
//            buttonStack.topAnchor.constraint(equalTo: pageControl.bottomAnchor, constant: 30),
//            buttonStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            buttonStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            buttonStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30)
//        ])
//    }
//    
//    private func setupButtonActions() {
//        addButton.addTarget(self, action: #selector(addButtonTapped), for: .touchUpInside)
//        myButton.addTarget(self, action: #selector(savedButtonTapped), for: .touchUpInside)
//        completedButton.addTarget(self, action: #selector(completedButtonTapped), for: .touchUpInside)
//        fourthButton.addTarget(self, action: #selector(fourthButtonTapped), for: .touchUpInside)
//    }
//    
//    // MARK: - Adaptive Layout
//    
//    private func setupAdaptiveLayout() {
//        if traitCollection.horizontalSizeClass == .regular {
//            // 📱 iPad / 💻 Mac
//            logoImageView.widthAnchor.constraint(equalToConstant: 140).isActive = true
//            logoImageView.heightAnchor.constraint(equalToConstant: 140).isActive = true
//            
//            welcomeLabel.font = UIFont.preferredFont(forTextStyle: .largeTitle)
//            descriptionLabel.font = UIFont.preferredFont(forTextStyle: .title1)
//            
//            [addButton, myButton, completedButton, fourthButton].forEach {
//                $0.titleLabel?.font = UIFont.preferredFont(forTextStyle: .title2)
//                $0.heightAnchor.constraint(equalToConstant: 80).isActive = true
//            }
//            
//            imageSlider.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.35).isActive = true
//            buttonStack.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.3).isActive = true
//        } else {
//            // 📱 iPhone
//            logoImageView.widthAnchor.constraint(equalToConstant: 80).isActive = true
//            logoImageView.heightAnchor.constraint(equalToConstant: 80).isActive = true
//            
//            welcomeLabel.font = UIFont.preferredFont(forTextStyle: .title2)
//            descriptionLabel.font = UIFont.preferredFont(forTextStyle: .body)
//            
//            [addButton, myButton, completedButton, fourthButton].forEach {
//                $0.titleLabel?.font = UIFont.preferredFont(forTextStyle: .headline)
//                $0.heightAnchor.constraint(equalToConstant: 60).isActive = true
//            }
//            
//            imageSlider.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.25).isActive = true
//            buttonStack.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.25).isActive = true
//        }
//    }
//    
//    // MARK: - Button Factory
//    
//    private static func makeButton(title: String, color: UIColor) -> UIButton {
//        let button = UIButton(type: .system)
//        button.setTitle(title, for: .normal)
//        button.setTitleColor(.white, for: .normal)
//        button.backgroundColor = color
//        button.layer.cornerRadius = 12
//        button.translatesAutoresizingMaskIntoConstraints = false
//        return button
//    }
//    
//    // MARK: - Auto Slide
//    
//    private func startAutoSlide() {
//        timer = Timer.scheduledTimer(timeInterval: 3.0, target: self, selector: #selector(autoSlideImages), userInfo: nil, repeats: true)
//    }
//    
//    private func stopAutoSlide() {
//        timer?.invalidate()
//        timer = nil
//    }
//    
//    @objc private func autoSlideImages() {
//        currentPage = (currentPage + 1) % sliderImages.count
//        let indexPath = IndexPath(item: currentPage, section: 0)
//        imageSlider.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
//        pageControl.currentPage = currentPage
//    }
//    
//    // MARK: - Button Actions
//    
//    @objc private func addButtonTapped() { present(AddNew(), animated: true) }
//    @objc private func savedButtonTapped() { present(PendingProjectViewController(), animated: true) }
//    @objc private func completedButtonTapped() { present(CompletedProjectViewController(), animated: true) }
//    @objc private func fourthButtonTapped() {
//        let plansVC = PlansViewController()
//        navigationController?.pushViewController(plansVC, animated: true)
//    }
//}
//
//// MARK: - CollectionView
//
//extension HomePage: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { sliderImages.count }
//    
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageSliderCell", for: indexPath) as! ImageSliderCell
//        cell.imageView.image = sliderImages[indexPath.item]
//        return cell
//    }
//    
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//        CGSize(width: collectionView.frame.width, height: collectionView.frame.height)
//    }
//    
//    func scrollViewDidScroll(_ scrollView: UIScrollView) {
//        let pageIndex = round(scrollView.contentOffset.x / scrollView.frame.width)
//        currentPage = Int(pageIndex)
//        pageControl.currentPage = currentPage
//    }
//    
//    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) { stopAutoSlide() }
//    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) { startAutoSlide() }
//}
//
//// MARK: - Image Slider Cell
//
//class ImageSliderCell: UICollectionViewCell {
//    let imageView: UIImageView = {
//        let iv = UIImageView()
//        iv.contentMode = .scaleAspectFill
//        iv.clipsToBounds = true
//        iv.translatesAutoresizingMaskIntoConstraints = false
//        return iv
//    }()
//    
//    override init(frame: CGRect) {
//        super.init(frame: frame)
//        contentView.addSubview(imageView)
//        NSLayoutConstraint.activate([
//            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
//            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
//            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
//            imageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
//        ])
//    }
//    
//    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
//}
//
//extension UIColor{
//    static func rgb(red: CGFloat,green: CGFloat ,blue: CGFloat) -> UIColor{
//        return UIColor(red: red/255, green: green/255 , blue: blue/255, alpha: 0.72)
//    }
//
//    static let mainTop = UIColor.rgb(red: 190, green: 220, blue: 230)
//    static let SavedButton = UIColor.rgb(red: 128, green: 0, blue: 0)
//    static let CompleteButton = UIColor.rgb(red: 201, green: 139, blue: 14)
//    static let AddButton = UIColor.rgb(red: 80, green: 135, blue: 110)
//    static let SavedProjectContainer = UIColor.rgb(red: 83, green: 75, blue: 61)
//    static let TextField = UIColor.rgb(red: 158, green: 203, blue: 212)
//    static let SavedField = UIColor.rgb(red: 254, green: 254, blue: 254)
//    static let mainBackground = UIColor(red: 0.08, green: 0.13, blue: 0.19, alpha: 1.0)
//
//}
//
import UIKit

class HomePage: UIViewController {
    
    // MARK: - UI Components
    
    private lazy var gradientLayer: CAGradientLayer = {
        let layer = CAGradientLayer()
        layer.colors = [
            UIColor(red: 0.95, green: 0.98, blue: 1.00, alpha: 1.00).cgColor,
            UIColor(red: 0.7, green: 0.85, blue: 0.9, alpha: 1.00).cgColor
        ]
        layer.locations = [0.0, 1.0]
        return layer
    }()
    
    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.showsVerticalScrollIndicator = false
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()
    
    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let logoImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(named: "Logo")
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let welcomeLabel: UILabel = {
        let lbl = UILabel()
        lbl.text = "Welcome to REALTOR CEILINGS"
        lbl.textColor = UIColor.label
        lbl.adjustsFontForContentSizeCategory = true
        lbl.textAlignment = .center
        lbl.numberOfLines = 0
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()
    
    private let descriptionLabel: UILabel = {
        let text = UILabel()
        text.text = "Calculate Ceilings Area, and Estimation Price Based on Ceiling, Hook and Binding types."
        text.adjustsFontForContentSizeCategory = true
        text.textColor = UIColor.secondaryLabel
        text.textAlignment = .center
        text.numberOfLines = 0
        text.lineBreakMode = .byWordWrapping
        text.translatesAutoresizingMaskIntoConstraints = false
        return text
    }()
    
    private lazy var imageSlider: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.delegate = self
        cv.dataSource = self
        cv.isPagingEnabled = true
        cv.showsHorizontalScrollIndicator = false
        cv.backgroundColor = .clear
        cv.register(ImageSliderCell.self, forCellWithReuseIdentifier: "ImageSliderCell")
        cv.layer.cornerRadius = 10
        cv.layer.masksToBounds = true
        cv.translatesAutoresizingMaskIntoConstraints = false
        return cv
    }()
    
    private let pageControl: UIPageControl = {
        let pc = UIPageControl()
        pc.currentPage = 0
        pc.numberOfPages = 6
        pc.currentPageIndicatorTintColor = .systemRed
        pc.pageIndicatorTintColor = .lightGray
        pc.translatesAutoresizingMaskIntoConstraints = false
        return pc
    }()
    
    // ✅ StackView for Buttons
    private lazy var buttonStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [row1Stack, row2Stack])
        stack.axis = .vertical
        stack.spacing = 20
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private lazy var row1Stack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [addButton, myButton])
        stack.axis = .horizontal
        stack.spacing = 16
        stack.distribution = .fillEqually
        return stack
    }()
    
    private lazy var row2Stack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [completedButton, fourthButton])
        stack.axis = .horizontal
        stack.spacing = 16
        stack.distribution = .fillEqually
        return stack
    }()
    
    // Buttons
    private let addButton = HomePage.makeButton(title: "Place'n Order", color: .systemBlue)
    private let myButton = HomePage.makeButton(title: "Current Orders", color: .systemGreen)
    private let completedButton = HomePage.makeButton(title: "Closed Orders", color: .systemOrange)
    private let fourthButton = HomePage.makeButton(title: "See Plan's", color: .systemPurple)
    
    private let sliderImages = [
        UIImage(named: "Standard"),
        UIImage(named: "Vaulted"),
        UIImage(named: "Tray"),
        UIImage(named: "Aluminum"),
        UIImage(named: "Cathedral"),
        UIImage(named: "Beam")
    ]
    
    private var timer: Timer?
    private var currentPage = 0
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupButtonActions()
        setupAdaptiveLayout()
        startAutoSlide()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradientLayer.frame = view.bounds
    }
    
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        setupAdaptiveLayout()
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        view.layer.insertSublayer(gradientLayer, at: 0)
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        contentView.addSubview(logoImageView)
        contentView.addSubview(welcomeLabel)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(imageSlider)
        contentView.addSubview(pageControl)
        contentView.addSubview(buttonStack)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            logoImageView.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: 20),
            logoImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            
            welcomeLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 20),
            welcomeLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            welcomeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            descriptionLabel.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 16),
            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            
            imageSlider.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 30),
            imageSlider.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            imageSlider.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            pageControl.topAnchor.constraint(equalTo: imageSlider.bottomAnchor, constant: 10),
            pageControl.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            
            buttonStack.topAnchor.constraint(equalTo: pageControl.bottomAnchor, constant: 30),
            buttonStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            buttonStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            buttonStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30)
        ])
    }
    
    private func setupButtonActions() {
        addButton.addTarget(self, action: #selector(addButtonTapped), for: .touchUpInside)
        myButton.addTarget(self, action: #selector(savedButtonTapped), for: .touchUpInside)
        completedButton.addTarget(self, action: #selector(completedButtonTapped), for: .touchUpInside)
        fourthButton.addTarget(self, action: #selector(fourthButtonTapped), for: .touchUpInside)
    }
    
    // MARK: - Adaptive Layout
    
    private func setupAdaptiveLayout() {
        if traitCollection.horizontalSizeClass == .regular {
            logoImageView.widthAnchor.constraint(equalToConstant: 140).isActive = true
            logoImageView.heightAnchor.constraint(equalToConstant: 140).isActive = true
            
            welcomeLabel.font = UIFont.preferredFont(forTextStyle: .largeTitle)
            descriptionLabel.font = UIFont.preferredFont(forTextStyle: .title1)
            
            [addButton, myButton, completedButton, fourthButton].forEach {
                $0.titleLabel?.font = UIFont.preferredFont(forTextStyle: .title2)
                $0.heightAnchor.constraint(equalToConstant: 80).isActive = true
            }
            
            imageSlider.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.35).isActive = true
            buttonStack.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.3).isActive = true
        } else {
            logoImageView.widthAnchor.constraint(equalToConstant: 80).isActive = true
            logoImageView.heightAnchor.constraint(equalToConstant: 80).isActive = true
            
            welcomeLabel.font = UIFont.preferredFont(forTextStyle: .title2)
            descriptionLabel.font = UIFont.preferredFont(forTextStyle: .body)
            
            [addButton, myButton, completedButton, fourthButton].forEach {
                $0.titleLabel?.font = UIFont.preferredFont(forTextStyle: .headline)
                $0.heightAnchor.constraint(equalToConstant: 60).isActive = true
            }
            
            imageSlider.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.25).isActive = true
            buttonStack.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.25).isActive = true
        }
    }
    
    // MARK: - Button Factory
    
    private static func makeButton(title: String, color: UIColor) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = color
        button.layer.cornerRadius = 12
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }
    
    // MARK: - Auto Slide
    
    private func startAutoSlide() {
        timer = Timer.scheduledTimer(timeInterval: 3.0, target: self, selector: #selector(autoSlideImages), userInfo: nil, repeats: true)
    }
    
    private func stopAutoSlide() {
        timer?.invalidate()
        timer = nil
    }
    
    @objc private func autoSlideImages() {
        currentPage = (currentPage + 1) % sliderImages.count
        let indexPath = IndexPath(item: currentPage, section: 0)
        imageSlider.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
        pageControl.currentPage = currentPage
    }
    
    // MARK: - Button Actions (Full Screen Push)
    
    @objc private func addButtonTapped() {
        let vc = AddNew()
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }
    
    @objc private func savedButtonTapped() {
        let vc = PendingProjectViewController()
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }
    
    @objc private func completedButtonTapped() {
        let vc = CompletedProjectViewController()
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }
    
    @objc private func fourthButtonTapped() {
        let vc = PlansViewController()
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }
}

// MARK: - CollectionView

extension HomePage: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { sliderImages.count }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageSliderCell", for: indexPath) as! ImageSliderCell
        cell.imageView.image = sliderImages[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        CGSize(width: collectionView.frame.width, height: collectionView.frame.height)
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let pageIndex = round(scrollView.contentOffset.x / scrollView.frame.width)
        currentPage = Int(pageIndex)
        pageControl.currentPage = currentPage
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) { stopAutoSlide() }
    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) { startAutoSlide() }
}

// MARK: - Image Slider Cell

class ImageSliderCell: UICollectionViewCell {
    let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(imageView)
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}

// MARK: - UIColor Extension

extension UIColor {
    static func rgb(red: CGFloat, green: CGFloat, blue: CGFloat) -> UIColor {
        return UIColor(red: red/255, green: green/255, blue: blue/255, alpha: 0.72)
    }

    static let mainTop = UIColor.rgb(red: 190, green: 220, blue: 230)
    static let SavedButton = UIColor.rgb(red: 128, green: 0, blue: 0)
    static let CompleteButton = UIColor.rgb(red: 201, green: 139, blue: 14)
    static let AddButton = UIColor.rgb(red: 80, green: 135, blue: 110)
    static let SavedProjectContainer = UIColor.rgb(red: 83, green: 75, blue: 61)
    static let TextField = UIColor.rgb(red: 158, green: 203, blue: 212)
    static let SavedField = UIColor.rgb(red: 254, green: 254, blue: 254)
    static let mainBackground = UIColor(red: 0.08, green: 0.13, blue: 0.19, alpha: 1.0)
}
