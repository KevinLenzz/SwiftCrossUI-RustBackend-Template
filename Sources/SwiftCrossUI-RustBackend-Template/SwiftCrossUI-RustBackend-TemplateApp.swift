import SwiftCrossUI
import DefaultBackend

@main
struct SwiftCrossUI_RustBackend_TemplateApp: App {
    @State var count = 0
    @State var message = "Click a button"

    var body: some Scene {
        WindowGroup("SwiftCrossUI-RustBackend-Template") {
            VStack {
                Text("🦀 Swift × Rust via swift-bridge").padding(.bottom, 8)
                Divider()
                Text(message).padding(.vertical, 4)
                Divider()
                HStack {
                    Button("-") { count -= 1 }
                    Text("Counter: \(count)")
                    Button("+") { count += 1 }
                }.padding(.vertical, 4)
                Divider()
                VStack {
                    HStack {
                        Button("Add via Rust") {
                            let a = UInt32(max(0, count))
                            count = Int(performCalc(CalcOperation.Add, a, 3))
                            message = "\(a) + 3 = \(count)"
                        }
                        Button("Multiply via Rust") {
                            let a = UInt32(max(1, count == 0 ? 1 : count))
                            count = Int(performCalc(CalcOperation.Multiply, a, 3))
                            message = "\(a) × 3 = \(count)"
                        }
                    }
                    HStack {
                        Button("Fibonacci(10)") {
                            let fib = compute_fibonacci(10)
                            message = "Fib(10) = \(fib.result)"
                            count = Int(fib.result)
                        }
                        Button("Greet from Rust") {
                            message = hello_from_rust().toString()
                        }
                    }
                    HStack {
                        Button("Versions") {
                            let v = get_versions()
                            message = "\(v.0.toString()) + \(v.1.toString())"
                        }
                    }
                }.padding(.vertical, 4)
            }
            .padding(16)
        }
    }
}
