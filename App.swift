import SwiftUI
import CoreLocation

final class Probe: NSObject, ObservableObject, CLLocationManagerDelegate {
    @Published var text = "Đang chờ vị trí..."
    private let manager = CLLocationManager()

    override init() {
        super.init()
        manager.delegate = self
        manager.requestWhenInUseAuthorization()
        manager.startUpdatingLocation()
    }

    func locationManager(_ m: CLLocationManager,
                         didUpdateLocations locs: [CLLocation]) {
        guard let l = locs.last else { return }
        let s = l.sourceInformation
        text = """
        time: \(l.timestamp)
        lat: \(l.coordinate.latitude)
        lon: \(l.coordinate.longitude)
        hAcc: \(l.horizontalAccuracy)
        alt: \(l.altitude)
        ellipsoidalAlt: \(l.ellipsoidalAltitude)
        vAcc: \(l.verticalAccuracy)
        speed: \(l.speed)
        speedAcc: \(l.speedAccuracy)
        course: \(l.course)
        courseAcc: \(l.courseAccuracy)
        floor: \(String(describing: l.floor?.level))
        sim: \(String(describing: s?.isSimulatedBySoftware))
        accessory: \(String(describing: s?.isProducedByAccessory))
        """
    }
}

@main
struct LocationTestApp: App {
    @StateObject private var probe = Probe()
    var body: some Scene {
        WindowGroup {
            ScrollView {
                Text(probe.text)
                    .font(.system(.footnote, design: .monospaced))
                    .padding()
            }
        }
    }
}
