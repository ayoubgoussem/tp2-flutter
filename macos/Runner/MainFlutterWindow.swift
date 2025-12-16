import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    // Configurer une taille minimale pour éviter les overflow
    self.minSize = NSSize(width: 900, height: 700)
    
    // Optionnel : Définir une taille initiale confortable
    let initialSize = NSSize(width: 1000, height: 750)
    self.setContentSize(initialSize)
    self.center()

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
