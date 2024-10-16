//
//  UIImage+Metadata.swift
//  lab-insta-parse
//
//  Created by Rudra Jhagroosingh on 10/15/24.
//

import Foundation
import UIKit
import CoreLocation
import ImageIO

extension UIImage {
    func getLocationData() -> CLLocationCoordinate2D? {
        guard let imageData = self.jpegData(compressionQuality: 1.0) else { return nil }
        let imageSource = CGImageSourceCreateWithData(imageData as CFData, nil)
        let metadata = CGImageSourceCopyPropertiesAtIndex(imageSource!, 0, nil) as? [String: Any]

        guard let gpsData = metadata?[kCGImagePropertyGPSDictionary as String] as? [String: Any] else {
            print("No GPS metadata found.")
            return nil
        }
        
        print("GPS Metadata: \(gpsData)") // Debug print to check what GPS metadata is present

        if let latitude = gpsData[kCGImagePropertyGPSLatitude as String] as? Double,
           let longitude = gpsData[kCGImagePropertyGPSLongitude as String] as? Double,
           let latitudeRef = gpsData[kCGImagePropertyGPSLatitudeRef as String] as? String,
           let longitudeRef = gpsData[kCGImagePropertyGPSLongitudeRef as String] as? String {
            let finalLatitude = latitudeRef == "S" ? -latitude : latitude
            let finalLongitude = longitudeRef == "W" ? -longitude : longitude
            return CLLocationCoordinate2D(latitude: finalLatitude, longitude: finalLongitude)
        }
        return nil
    }
}
