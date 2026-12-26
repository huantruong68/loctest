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
        lat: \(l.coordinate.latitude)
        lon: \(l.coordinate.longitude)
        sim: \(String(describing: s?.isSimulatedBySoftware))
        accessory: \(String(describing: s?.isProducedByAccessory))
        """
    }
}

@main
struct LocationTestApp: App {
    @StateObject private var probe = Probe()
    var body: some Scene {
        WindowGroup { Text(probe.text).padding() }
    }
}
