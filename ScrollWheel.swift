import CoreGraphics

enum ScrollWheel {
    static func reverseVerticalDelta(of event: CGEvent) {
        // Touch surfaces use continuous scrolling or provide gesture phases.
        guard event.type == .scrollWheel,
              event.getIntegerValueField(.scrollWheelEventIsContinuous) == 0,
              event.getIntegerValueField(.scrollWheelEventScrollPhase) == 0,
              event.getIntegerValueField(.scrollWheelEventMomentumPhase) == 0
        else { return }

        // Save all three values before writing. Setting the line delta can
        // also change the pixel delta in Core Graphics.
        let lines = event.getIntegerValueField(.scrollWheelEventDeltaAxis1)
        let fixed = event.getIntegerValueField(.scrollWheelEventFixedPtDeltaAxis1)
        let pixels = event.getIntegerValueField(.scrollWheelEventPointDeltaAxis1)
        guard lines != 0 || fixed != 0 || pixels != 0 else { return }

        event.setIntegerValueField(.scrollWheelEventDeltaAxis1, value: -lines)
        event.setIntegerValueField(.scrollWheelEventFixedPtDeltaAxis1, value: -fixed)
        event.setIntegerValueField(.scrollWheelEventPointDeltaAxis1, value: -pixels)
    }
}

final class ScrollWheelTap {
    private var port: CFMachPort?
    private var source: CFRunLoopSource?

    // Start, stop, and event delivery all run on the main run loop.
    func start() -> Bool {
        if let port, CFMachPortIsValid(port) {
            if !CGEvent.tapIsEnabled(tap: port) {
                CGEvent.tapEnable(tap: port, enable: true)
            }
            if CGEvent.tapIsEnabled(tap: port) { return true }
        }
        stop()

        let mask = CGEventMask(1) << CGEventType.scrollWheel.rawValue
        guard let port = CGEvent.tapCreate(
            tap: .cgSessionEventTap,
            place: .headInsertEventTap,
            options: .defaultTap,
            eventsOfInterest: mask,
            callback: { _, type, event, context in
                switch type {
                case .tapDisabledByTimeout, .tapDisabledByUserInput:
                    if let context = context,
                       let port = Unmanaged<ScrollWheelTap>.fromOpaque(context)
                           .takeUnretainedValue().port {
                        CGEvent.tapEnable(tap: port, enable: true)
                    }
                case .scrollWheel:
                    ScrollWheel.reverseVerticalDelta(of: event)
                default:
                    break
                }
                return Unmanaged.passUnretained(event)
            },
            userInfo: Unmanaged.passUnretained(self).toOpaque()
        ) else { return false }

        guard let source = CFMachPortCreateRunLoopSource(nil, port, 0) else {
            CFMachPortInvalidate(port)
            return false
        }
        self.port = port
        self.source = source
        CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes)
        CGEvent.tapEnable(tap: port, enable: true)
        guard CGEvent.tapIsEnabled(tap: port) else {
            stop()
            return false
        }
        return true
    }

    func stop() {
        if let port { CFMachPortInvalidate(port) }
        if let source { CFRunLoopRemoveSource(CFRunLoopGetMain(), source, .commonModes) }
        port = nil
        source = nil
    }

    deinit {
        stop()
    }
}
