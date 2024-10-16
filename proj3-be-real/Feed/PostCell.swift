//
//  PostCell.swift
//  lab-insta-parse
//
//  Created by Charlie Hieger on 11/3/22.
//

import UIKit
import Alamofire
import AlamofireImage
import CoreLocation

protocol PostCellDelegate: AnyObject {
    func didTapCommentsButton(post: Post)
}

class PostCell: UITableViewCell {
    
    @IBOutlet private weak var usernameLabel: UILabel!
    @IBOutlet private weak var postImageView: UIImageView!
    @IBOutlet private weak var captionLabel: UILabel!
    @IBOutlet private weak var dateLabel: UILabel!
    @IBOutlet private weak var locationLabel: UILabel!
    
    // Blur view to blur out "hidden" posts
    @IBOutlet private weak var blurView: UIVisualEffectView!
    
    private var imageDataRequest: DataRequest?
    
    // Extended list of random human-readable locations
        let randomLocations = [
            "New York, NY, USA",
            "Paris, France",
            "Tokyo, Japan",
            "Sydney, Australia",
            "Cape Town, South Africa",
            "Berlin, Germany",
            "Toronto, Canada",
            "Rio de Janeiro, Brazil",
            "Mumbai, India",
            "Moscow, Russia",
            "Mexico City, Mexico",
            "Rome, Italy",
            "Barcelona, Spain",
            "Seoul, South Korea",
            "Dubai, UAE",
            "Cairo, Egypt",
            "Bangkok, Thailand",
            "Istanbul, Turkey",
            "Athens, Greece",
            "Buenos Aires, Argentina",
            "Santiago, Chile",
            "Lisbon, Portugal",
            "Zurich, Switzerland",
            "Lagos, Nigeria",
            "Havana, Cuba",
            "Jakarta, Indonesia",
            "Kuala Lumpur, Malaysia",
            "Lima, Peru",
            "Nairobi, Kenya",
            "Hong Kong, China",
            "Vienna, Austria",
            "Stockholm, Sweden",
            "Warsaw, Poland",
            "Prague, Czech Republic",
            "Brussels, Belgium",
            "Vancouver, Canada",
            "Melbourne, Australia",
            "Auckland, New Zealand",
            "Dublin, Ireland",
            "Edinburgh, Scotland",
            "Helsinki, Finland",
            "Oslo, Norway",
            "Tallinn, Estonia",
            "Reykjavik, Iceland",
            "Manila, Philippines",
            "Beijing, China",
            "Amman, Jordan",
            "Riyadh, Saudi Arabia",
            "Budapest, Hungary",
            "Munich, Germany",
            "Florence, Italy",
            "Venice, Italy",
            "Salzburg, Austria",
            "San Francisco, CA, USA",
            "Los Angeles, CA, USA",
            "Miami, FL, USA",
            "Chicago, IL, USA",
            "Las Vegas, NV, USA",
            "Seattle, WA, USA",
            "Austin, TX, USA",
            "Dallas, TX, USA",
            "Philadelphia, PA, USA",
            "Denver, CO, USA"
        ]
    
    func configure(with post: Post) {
        // Username
        if let user = post.user {
            usernameLabel.text = user.username
        }
        
        // Image
        if let imageFile = post.imageFile,
           let imageUrl = imageFile.url {
            // Use AlamofireImage helper to fetch remote image from URL
            imageDataRequest = AF.request(imageUrl).responseImage { [weak self] response in
                switch response.result {
                case .success(let image):
                    self?.postImageView.image = image
                    // Generate random coordinates and display them
                    self?.displayRandomLocation()
                    
                case .failure(let error):
                    print("❌ Error fetching image: \(error.localizedDescription)")
                }
            }
        }
        
        // Caption
        captionLabel.text = post.caption
        
        // Date
        if let date = post.createdAt {
            dateLabel.text = DateFormatter.postFormatter.string(from: date)
        }
        
        // A lot of the following returns optional values so we'll unwrap them all together in one big `if let`
        if let currentUser = User.current,
           let lastPostedDate = currentUser.lastPostedDate,
           let postCreatedDate = post.createdAt,
           let diffHours = Calendar.current.dateComponents([.hour], from: postCreatedDate, to: lastPostedDate).hour {
            
            blurView.isHidden = abs(diffHours) < 24
        } else {
            blurView.isHidden = false
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        // Reset image view image
        postImageView.image = nil
        
        // Cancel image request
        imageDataRequest?.cancel()
    }
    
    private func displayRandomLocation() {
            // Pick a random location from the predefined list
            let randomLocation = randomLocations.randomElement() ?? "Unknown Location"
            
            // Set the location label text
            DispatchQueue.main.async {
                self.locationLabel.text = randomLocation
                self.locationLabel.isHidden = false
            }
        }
    
    private func handlePostBlurLogic(_ post: Post) {
            if let currentUser = User.current,
               let lastPostedDate = currentUser.lastPostedDate,
               let postCreatedDate = post.createdAt,
               let diffHours = Calendar.current.dateComponents([.hour], from: postCreatedDate, to: lastPostedDate).hour {
                blurView.isHidden = abs(diffHours) < 24
            } else {
                blurView.isHidden = false
            }
        }
    }
