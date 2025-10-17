//
//  WeatherViewController.swift
//  Weather App
//
//  Created by BERKAY TURAN on 15.10.2025.
//

import UIKit
import CoreLocation

class WeatherViewController: UIViewController, UITextFieldDelegate, CLLocationManagerDelegate {
    
    @IBOutlet weak var conditionImageView: UIImageView!
    @IBOutlet weak var temperatureLabel: UILabel!
    @IBOutlet weak var cityLabel: UILabel!
    @IBOutlet weak var searchTextField: UITextField!
    
    var weatherManager = WeatherManager()
    private let locationManager = CLLocationManager()
     
    override func viewDidLoad() {
        super.viewDidLoad()
        searchTextField.delegate = self
        
        // Konum yöneticisini ayarla
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyHundredMeters
        locationManager.requestWhenInUseAuthorization()
        
        if CLLocationManager.authorizationStatus() == .authorizedWhenInUse || CLLocationManager.authorizationStatus() == .authorizedAlways {
            locationManager.requestLocation()
        }
    }
    
    @IBAction func searchPressed(_ sender: UIButton) {
        searchTextField.endEditing(true)
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
            searchTextField.endEditing(true)
            return true
        }
        
        func textFieldDidEndEditing(_ textField: UITextField) {
            if let city = searchTextField.text, !city.isEmpty {
                Task {
                    await updateWeather(for: city)
                }
            }
            searchTextField.text = ""
        }
    
    func updateWeather(for city: String) async {
            do {
                if let weather = try await weatherManager.fetchWeather(cityName: city) {
                    DispatchQueue.main.async {
                        self.cityLabel.text = city
                        self.temperatureLabel.text = String(format: "%.0f°C", weather.temperature)
                        self.conditionImageView.image = UIImage(systemName: weather.symbolName)
                    }
                } else {
                    showAlert(title: "Hata", message: "Şehir bulunamadı.")
                }
            } catch {
                showAlert(title: "Hata", message: "Veri alınamadı: \(error.localizedDescription)")
            }
        }
        
        
        func updateWeather(for location: CLLocation) async {
            do {
                let weather = try await weatherManager.fetchWeather(for: location)
                DispatchQueue.main.async {
                    self.cityLabel.text = "Konumunuz"
                    self.temperatureLabel.text = String(format: "%.0f°C", weather.temperature)
                    self.conditionImageView.image = UIImage(systemName: weather.symbolName)
                }
            } catch {
                showAlert(title: "Hata", message: "Veri alınamadı: \(error.localizedDescription)")
            }
        }
        
        func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
            if let location = locations.first {
                Task {
                    await updateWeather(for: location)
                }
            }
        }
        
        func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
            print("Konum alınamadı: \(error.localizedDescription)")
        }
        
        func showAlert(title: String, message: String) {
            DispatchQueue.main.async {
                let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "Tamam", style: .default))
                self.present(alert, animated: true)
            }
        }
    }
